/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import data.dao.Database;
import java.io.IOException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.PrintWriter;
import model.Category;
import model.Product;

/**
 *
 * @author dell
 */
@WebServlet(name = "CuaHangServlet", urlPatterns = {"/cuahang"})
public class CuaHangServlet extends HttpServlet {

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
            out.println("<title>Servlet CuaHangServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet CuaHangServlet at " + request.getContextPath() + "</h1>");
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
        String keyword = request.getParameter("keyword");
        String cidStr = request.getParameter("cid");
        
        List<Product> listProduct;
        int categoryId = 0;
        
        try {
            if (cidStr != null) categoryId = Integer.parseInt(cidStr);
        } catch (NumberFormatException e) { }

        if (keyword != null && !keyword.trim().isEmpty()) {
            listProduct = Database.getProductDao().searchProducts(keyword.trim());
            request.setAttribute("title", "Tìm kiếm: " + keyword);
            request.setAttribute("searchKeyword", keyword);
        } else if (categoryId > 0) {
            listProduct = Database.getProductDao().findProductsByCategory(categoryId, 0, 100); 
            request.setAttribute("title", "Sản phẩm theo danh mục");
            request.setAttribute("activeCid", categoryId);
        } else {
            listProduct = Database.getProductDao().findAllProduct();
            request.setAttribute("title", "Tất cả sản phẩm");
        }

        List<Category> listCategory = Database.getCategoryDao().findAllCategory();
        request.setAttribute("listProduct", listProduct);
        request.setAttribute("listCategory", listCategory);
        request.getRequestDispatcher("/views/cuahang.jsp").include(request, response);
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
        processRequest(request, response);
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
