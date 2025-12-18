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
import java.io.PrintWriter;
import java.util.List;
import model.CartItem;
import model.Coupon;

/**
 *
 * @author dell
 */
@WebServlet(name = "MaGiamGiaServlet", urlPatterns = {"/magiamgia"})
public class MaGiamGiaServlet extends HttpServlet {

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
            out.println("<title>Servlet MaGiamGiaServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet MaGiamGiaServlet at " + request.getContextPath() + "</h1>");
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
        HttpSession session = request.getSession();
        if ("remove".equals(action)) {
            // Xóa hết thông tin mã trong session
            session.removeAttribute("appliedCoupon");
            session.removeAttribute("couponError");
            session.removeAttribute("couponSuccess");
        }
        response.sendRedirect("thanhtoan");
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
        String action = request.getParameter("action");
        HttpSession session = request.getSession();
        if ("apply".equals(action)) {
            String code = request.getParameter("code");
            Coupon coupon = Database.getCouponDao().findByCode(code);
            List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
            double totalMoney = 0;
            if (cart != null) {
                for (CartItem item : cart) totalMoney += item.getTotalPrice();
            }
            if (coupon != null) {
                if (coupon.getMinOrderValue().doubleValue() > totalMoney) {
                    session.setAttribute("couponError", "Đơn hàng chưa đủ điều kiện (Tối thiểu " + String.format("%,.0f", coupon.getMinOrderValue()) + "đ)");
                    session.removeAttribute("appliedCoupon");
                    session.removeAttribute("couponSuccess");
                } else {
                    session.setAttribute("appliedCoupon", coupon);
                    session.setAttribute("couponSuccess", "Đã áp dụng mã: " + code);
                    session.removeAttribute("couponError");
                }
            } else {
                session.setAttribute("couponError", "Mã không hợp lệ hoặc đã hết hạn!");
                session.removeAttribute("appliedCoupon");
                session.removeAttribute("couponSuccess");
            }
        }
        response.sendRedirect("thanhtoan");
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
