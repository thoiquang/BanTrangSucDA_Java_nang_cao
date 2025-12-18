
/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import data.dao.Database;
import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;
import java.io.PrintWriter;
import model.News;
import model.User;
import java.nio.file.Paths;

/**
 *
 * @author dell
 */
@WebServlet(name = "AdminNewsEditServlet", urlPatterns = {"/admin/tintuc/sua"})
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2, maxFileSize = 1024 * 1024 * 10, maxRequestSize = 1024 * 1024 * 50)
public class AdminNewsEditServlet extends HttpServlet {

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
            out.println("<title>Servlet AdminNewsEditServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet AdminNewsEditServlet at " + request.getContextPath() + "</h1>");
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
        String idStr = request.getParameter("id");
        if (idStr != null) {
            int id = Integer.parseInt(idStr);
            News news = Database.getNewsDao().findById(id);
            request.setAttribute("news", news);
            request.setAttribute("action", "Sửa");
        } else {
            request.setAttribute("action", "Thêm mới");
        }
        
        request.setAttribute("isForm", true); 
        request.getRequestDispatcher("/views/admin_suatintuc.jsp").include(request, response);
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
        User user = (User) request.getSession().getAttribute("user");
        String author = (user != null) ? user.getFullName() : "Admin";

        News news = new News();
        int id = 0;
        try { id = Integer.parseInt(request.getParameter("id")); } catch (Exception e) {}
        
        news.setId(id);
        news.setTitle(request.getParameter("title"));
        news.setShortDescription(request.getParameter("shortDescription"));
        news.setContent(request.getParameter("content"));
        news.setAuthor(author);

        String oldImage = request.getParameter("oldImage");
        String newImage = uploadFile(request);
        news.setImage((newImage != null) ? newImage : (oldImage != null ? oldImage : ""));

        if (id == 0) Database.getNewsDao().insert(news);
        else Database.getNewsDao().update(news);

        response.sendRedirect(request.getContextPath() + "/admin/tintuc");
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    private String uploadFile(HttpServletRequest request) {
        try {
            Part filePart = request.getPart("imageFile");
            if (filePart != null && filePart.getSize() > 0) {
                String fileName = "news_" + System.currentTimeMillis() + ".jpg"; 
                String uploadPath = getServletContext().getRealPath("/") + "assets/images";
                java.io.File uploadDir = new java.io.File(uploadPath);
                if (!uploadDir.exists()) uploadDir.mkdirs();
                filePart.write(uploadPath + java.io.File.separator + fileName);
                return fileName; 
            }
        } catch (Exception e) { }
        return null;
    }
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
