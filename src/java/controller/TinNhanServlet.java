/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import data.dao.Database;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.util.List;
import model.Message;
import model.User;
import java.io.PrintWriter;

/**
 *
 * @author dell
 */
@WebServlet(name = "TinNhanServlet", urlPatterns = {"/tinnhan"})
public class TinNhanServlet extends HttpServlet {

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
            out.println("<title>Servlet TinNhanServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet TinNhanServlet at " + request.getContextPath() + "</h1>");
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
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        if ("get_messages".equals(request.getParameter("action"))) {
            response.setContentType("application/json");
            response.setCharacterEncoding("UTF-8");
            PrintWriter out = response.getWriter();
            if (user != null) {
                List<Message> list = Database.getMessageDao().getMessagesByUserId(user.getId());
                out.print(convertListToJson(list));
            } else {
                out.print("[]");
            }
            return;
        }
        if (user != null) {
            request.setAttribute("listMsg", Database.getMessageDao().getMessagesByUserId(user.getId()));
            request.getRequestDispatcher("/views/tinnhan_khachhang.jsp").forward(request, response);
        } else {
            response.sendRedirect("dangnhap");
        }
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
        HttpSession session = request.getSession();
        User user = (User) session.getAttribute("user");
        
        if (user != null) {
            String msgContent = request.getParameter("message");
            if (msgContent != null && !msgContent.trim().isEmpty()) {
                Message msg = new Message();
                msg.setUserId(user.getId());
                msg.setMessage(msgContent);
                msg.setAdminReply(false);
                Database.getMessageDao().insertMessage(msg);
            }
        }
        response.getWriter().write("success");
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    private String convertListToJson(List<Message> list) {
        StringBuilder json = new StringBuilder("[");
        java.text.SimpleDateFormat sdf = new java.text.SimpleDateFormat("HH:mm");
        for (int i = 0; i < list.size(); i++) {
            Message m = list.get(i);
            String cleanMsg = m.getMessage()
                    .replace("\\", "\\\\")
                    .replace("\"", "\\\"")
                    .replace("\n", " ")
                    .replace("\r", "");
            json.append("{");
            json.append("\"message\":\"").append(cleanMsg).append("\",");
            json.append("\"isAdminReply\":").append(m.isAdminReply()).append(",");
            json.append("\"createdAt\":\"").append(sdf.format(m.getCreatedAt())).append("\""); // THÊM DÒNG NÀY
            json.append("}");
        
            if (i < list.size() - 1) json.append(",");
        }
        json.append("]");
        return json.toString();
    }
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
