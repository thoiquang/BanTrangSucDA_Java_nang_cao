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
import jakarta.servlet.http.HttpSession;
import java.io.PrintWriter;
import model.CartItem;
import model.User;
import model.Coupon;
import java.math.BigDecimal;

/**
 *
 * @author dell
 */
@WebServlet(name = "ThanhToanServlet", urlPatterns = {"/thanhtoan"})
public class ThanhToanServlet extends HttpServlet {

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
            out.println("<title>Servlet ThanhToanServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet ThanhToanServlet at " + request.getContextPath() + "</h1>");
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
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
        if (user == null) { response.sendRedirect("dangnhap"); return; }
        if (cart == null || cart.isEmpty()) { response.sendRedirect("cuahang"); return; }
        double totalMoney = 0;
        for (CartItem item : cart) totalMoney += item.getTotalPrice();
        double discountAmount = 0;
        Coupon coupon = (Coupon) session.getAttribute("appliedCoupon");
        if (coupon != null) {
            if (totalMoney >= coupon.getMinOrderValue().doubleValue()) {
                if (coupon.getDiscountPercent() > 0) {
                    discountAmount = totalMoney * coupon.getDiscountPercent() / 100.0;
                } else {
                    discountAmount = coupon.getDiscountAmount().doubleValue();
                }
                if (discountAmount > totalMoney) discountAmount = totalMoney;
            } else {
                session.removeAttribute("appliedCoupon");
                session.setAttribute("couponError", "Mã đã bị hủy do đơn hàng không đủ điều kiện.");
            }
        }
        double finalTotal = totalMoney - discountAmount;
        request.setAttribute("originalTotal", totalMoney);
        request.setAttribute("discountAmount", discountAmount);
        request.setAttribute("finalTotal", finalTotal);
        
        request.getRequestDispatcher("/views/thanhtoan.jsp").include(request, response);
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
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
        if (user == null || cart == null || cart.isEmpty()) { response.sendRedirect("home"); return; }
        String fullname = request.getParameter("fullname");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");
        String note = request.getParameter("note");
        String paymentMethod = request.getParameter("paymentMethod");
        double totalMoney = 0;
        for (CartItem item : cart) totalMoney += item.getTotalPrice();
        double discountAmount = 0;
        Coupon coupon = (Coupon) session.getAttribute("appliedCoupon");
        if (coupon != null && totalMoney >= coupon.getMinOrderValue().doubleValue()) {
             if (coupon.getDiscountPercent() > 0) {
                discountAmount = totalMoney * coupon.getDiscountPercent() / 100.0;
            } else {
                discountAmount = coupon.getDiscountAmount().doubleValue();
            }
             if (discountAmount > totalMoney) discountAmount = totalMoney;
        }
        double finalTotal = totalMoney - discountAmount;
        if ("WALLET".equals(paymentMethod)) {
            BigDecimal totalBig = BigDecimal.valueOf(finalTotal);
            if (user.getBalance() == null) user.setBalance(BigDecimal.ZERO);
            if (user.getBalance().compareTo(totalBig) < 0) {
                request.setAttribute("error", "Số dư không đủ thanh toán!");
                request.setAttribute("originalTotal", totalMoney);
                request.setAttribute("discountAmount", discountAmount);
                request.setAttribute("finalTotal", finalTotal);
                request.getRequestDispatcher("/views/thanhtoan.jsp").include(request, response);
                return;
            } else {
                Database.getUserDao().updateBalance(user.getId(), totalBig.negate());
                user.setBalance(user.getBalance().subtract(totalBig));
                session.setAttribute("user", user);
                note = (note == null ? "" : note) + " [Đã thanh toán qua Ví]";
            }
        }
        int orderId = Database.getOrderDao().createOrder(user, cart, note, fullname, phone, address, finalTotal, discountAmount);
        if (orderId > 0) {
            if (coupon != null) Database.getCouponDao().updateUsage(coupon.getId());
            session.removeAttribute("cart");
            session.removeAttribute("appliedCoupon");
            session.removeAttribute("couponSuccess");
            session.removeAttribute("couponError");
            request.setAttribute("successMessage", "Đơn hàng #" + orderId + " thành công.");
            request.getRequestDispatcher("/views/dathangthanhcong.jsp").include(request, response);
        } else {
            request.setAttribute("error", "Lỗi hệ thống.");
            doGet(request, response);
        }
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
