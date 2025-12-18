/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import data.dao.Database;
import java.io.IOException;
import java.math.BigDecimal;
import java.sql.Date;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.PrintWriter;
import model.Coupon;

/**
 *
 * @author dell
 */
@WebServlet(name = "AdminMaGiamGiaServlet", urlPatterns = {"/admin/khuyenmai"})
public class AdminKhuyenMaiServlet extends HttpServlet {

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
            out.println("<title>Servlet AdminMaGiamGiaServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet AdminMaGiamGiaServlet at " + request.getContextPath() + "</h1>");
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
        if (action == null) action = "list";
        if ("create".equals(action)) {
            request.setAttribute("isForm", true);
            request.getRequestDispatcher("/views/admin_suakhuyenmai.jsp").include(request, response);
        } 
        else if ("edit".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            Coupon c = Database.getCouponDao().findById(id);
            request.setAttribute("coupon", c);
            request.setAttribute("isForm", true);
            request.getRequestDispatcher("/views/admin_suakhuyenmai.jsp").include(request, response);
        } 
        else if ("delete".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            Database.getCouponDao().delete(id);
            response.sendRedirect("khuyenmai");
        } 
        else {
            request.setAttribute("listCoupon", Database.getCouponDao().findAll());
            request.setAttribute("isForm", false);
            request.getRequestDispatcher("/views/admin_khuyenmai.jsp").include(request, response);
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
        String action = request.getParameter("action");
        
        Coupon c = new Coupon();
        try {
            c.setCode(request.getParameter("code"));
            c.setDiscountPercent(Integer.parseInt(request.getParameter("discount_percent")));
            c.setDiscountAmount(new BigDecimal(request.getParameter("discount_amount")));
            c.setMinOrderValue(new BigDecimal(request.getParameter("min_order_value")));
            c.setUsageLimit(Integer.parseInt(request.getParameter("usage_limit")));
            c.setStatus(request.getParameter("status") != null);
            
            String dateStr = request.getParameter("expiration_date");
            if(dateStr != null && !dateStr.isEmpty()) {
                c.setExpirationDate(Date.valueOf(dateStr));
            }
            
            if ("update".equals(action)) {
                c.setId(Integer.parseInt(request.getParameter("id")));
                Database.getCouponDao().update(c);
            } else {
                Database.getCouponDao().insert(c);
            }
        } catch (Exception e) {
            e.printStackTrace();
        }
        response.sendRedirect("khuyenmai");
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
