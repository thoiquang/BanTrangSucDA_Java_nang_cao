/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import java.io.BufferedReader;
import java.io.IOException;
import java.io.InputStreamReader;
import java.io.OutputStream;
import java.net.HttpURLConnection;
import java.net.URL;
import java.nio.charset.StandardCharsets;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.PrintWriter;

/**
 *
 * @author dell
 */
@WebServlet(name = "TroLyAIServlet", urlPatterns = {"/trolyai"})
public class TroLyAIServlet extends HttpServlet {

    /**
     * Processes requests for both HTTP <code>GET</code> and <code>POST</code>
     * methods.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    protected void processRequest(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.setContentType("text/html;charset=UTF-8");
        try (PrintWriter out = response.getWriter()) {
            /* TODO output your page here. You may use following sample code. */
            out.println("<!DOCTYPE html>");
            out.println("<html>");
            out.println("<head>");
            out.println("<title>Servlet TroLyAIServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet TroLyAIServlet at " + request.getContextPath() + "</h1>");
            out.println("</body>");
            out.println("</html>");
        }
    }

    // <editor-fold defaultstate="collapsed" desc="HttpServlet methods. Click on the + sign on the left to edit the code.">
    /**
     * Handles the HTTP <code>GET</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    private static final String API_KEY = "AIzaSyBFb3nbPj1dxRHRhxQ3M7i6FeI4L0VVKnw"; 
    private static final String API_URL = "https://generativelanguage.googleapis.com/v1/models/gemini-1.5-flash:generateContent?key=" + API_KEY;
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/views/tinnhan_ai.jsp").include(request, response);
    }

    /**
     * Handles the HTTP <code>POST</code> method.
     *
     * @param request servlet request
     * @param response servlet response
     * @throws ServletException if a servlet-specific error occurs
     * @throws IOException if an I/O error occurs
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setCharacterEncoding("UTF-8");
        response.setContentType("text/plain; charset=UTF-8");
        String userPrompt = request.getParameter("prompt"); 
        
        if (userPrompt == null || userPrompt.trim().isEmpty()) {
            response.getWriter().write("Bạn chưa nhập câu hỏi.");
            return;
        }

        try {
            String aiResponse = callGeminiAPI(userPrompt);
            response.getWriter().write(aiResponse);
        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().write("Lỗi kết nối AI: " + e.getMessage());
        }
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    private String callGeminiAPI(String prompt) throws Exception {
        URL url = new URL(API_URL);
        HttpURLConnection conn = (HttpURLConnection) url.openConnection();
        conn.setRequestMethod("POST");
        conn.setRequestProperty("Content-Type", "application/json");
        conn.setDoOutput(true);

        String jsonBody = "{ \"contents\": [{ \"parts\": [{ \"text\": \"" + escapeJsonString(prompt) + "\" }] }] }";
        
        try (OutputStream os = conn.getOutputStream()) {
            os.write(jsonBody.getBytes(StandardCharsets.UTF_8));
        }
        int responseCode = conn.getResponseCode();
        
        if (responseCode == HttpURLConnection.HTTP_OK) {
            try (BufferedReader br = new BufferedReader(new InputStreamReader(conn.getInputStream(), StandardCharsets.UTF_8))) {
                StringBuilder sb = new StringBuilder();
                String line;
                while ((line = br.readLine()) != null) sb.append(line.trim());
                return extractTextFromResponse(sb.toString());
            }
        } else {
            BufferedReader errorReader = new BufferedReader(new InputStreamReader(conn.getErrorStream(), StandardCharsets.UTF_8));
            StringBuilder errorSB = new StringBuilder();
            String line;
            while ((line = errorReader.readLine()) != null) errorSB.append(line);
            System.err.println("--- LỖI TỪ GOOGLE GEMINI ---");
            System.err.println("Mã lỗi: " + responseCode);
            System.err.println("Nội dung: " + errorSB.toString());
            System.err.println("----------------------------");
            if (responseCode == 429) return "Lỗi: Bạn đã nhắn quá nhanh, hãy chờ 1 chút rồi thử lại.";
            if (responseCode == 400) return "Lỗi: API Key không chính xác hoặc đã bị vô hiệu hóa.";
            return "AI đang bận (Mã lỗi: " + responseCode + ") hãy kiểm tra Console NetBeans.";
        }
    }

    private String escapeJsonString(String input) {
        return input.replace("\\", "\\\\").replace("\"", "\\\"").replace("\n", "\\n");
    }

    private String extractTextFromResponse(String jsonResponse) {
        try {
            String marker = "\"text\": \"";
            int startIndex = jsonResponse.indexOf(marker);
            if (startIndex != -1) {
                startIndex += marker.length();
                int endIndex = -1;
                for (int i = startIndex; i < jsonResponse.length(); i++) {
                    if (jsonResponse.charAt(i) == '"' && jsonResponse.charAt(i-1) != '\\') {
                        endIndex = i;
                        break;
                    }
                }
                if (endIndex != -1) {
                    String result = jsonResponse.substring(startIndex, endIndex);
                    return result.replace("\\n", "\n").replace("\\\"", "\"").replace("\\\\", "\\");
                }
            }
        } catch (Exception e) { e.printStackTrace(); }
        return "AI đã nhận tin nhưng cấu trúc phản hồi không đọc được. Có thể nội dung bị chặn do chính sách an toàn.";
    }
    public TroLyAIServlet() {
        super();
    }
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
