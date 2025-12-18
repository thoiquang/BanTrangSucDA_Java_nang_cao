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
import java.io.PrintWriter;
import java.util.List;
import model.Message;
import model.User;

/**
 *
 * @author dell
 */
@WebServlet(name = "AdminTinNhanServlet", urlPatterns = {"/admin/tinnhan"})
public class AdminTinNhanServlet extends HttpServlet {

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
            out.println("<title>Servlet AdminTinNhanServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet AdminTinNhanServlet at " + request.getContextPath() + "</h1>");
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
        String action = request.getParameter("action");
        if ("get_messages_ajax".equals(action)) {
            int userId = Integer.parseInt(request.getParameter("uid"));
            List<Message> messages = Database.getMessageDao().getMessagesByUserId(userId);
            response.setContentType("application/json");
            response.setCharacterEncoding("UTF-8");
            response.getWriter().print(convertListToJson(messages));
            return;
        }
        if ("detail".equals(action)) {
            int userId = Integer.parseInt(request.getParameter("uid"));
            Database.getMessageDao().markAsRead(userId);
            List<Message> messages = Database.getMessageDao().getMessagesByUserId(userId);
            User chatUser = Database.getUserDao().findAllUsers().stream().filter(u -> u.getId() == userId).findFirst().orElse(null);
            
            request.setAttribute("chatUser", chatUser);
            request.setAttribute("messages", messages);
            request.setAttribute("isDetail", true);
            request.getRequestDispatcher("/views/admin_tinnhan.jsp").include(request, response);
        } else {
            List<User> listChatUsers = Database.getMessageDao().getUsersWhoMessaged();
            request.setAttribute("listChatUsers", listChatUsers);
            request.setAttribute("isDetail", false);
            request.getRequestDispatcher("/views/admin_tinnhan.jsp").include(request, response);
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
        int userId = Integer.parseInt(request.getParameter("user_id"));
        String content = request.getParameter("message");
        
        Message msg = new Message();
        msg.setUserId(userId);
        msg.setMessage(content);
        msg.setAdminReply(true);
        Database.getMessageDao().insertMessage(msg);
        Database.getNotificationDao().create(userId, "Bạn có tin nhắn mới từ quản trị viên.");
        response.sendRedirect("tinnhan?action=detail&uid=" + userId);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    private String convertListToJson(List<Message> list) {
        StringBuilder json = new StringBuilder("[");
        for (int i = 0; i < list.size(); i++) {
            Message m = list.get(i);
            String cleanMsg = m.getMessage().replace("\"", "\\\"").replace("\n", " ");
            json.append("{\"message\":\"").append(cleanMsg).append("\",");
            json.append("\"adminReply\":").append(m.isAdminReply()).append("}");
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
