/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import data.dao.Database;
import data.utils.MD5; 
import java.io.IOException;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.PrintWriter;
import model.Order;
import model.OrderDetail;
import model.User;
import java.math.BigDecimal;

/**
 *
 * @author dell
 */
@WebServlet(name = "TaiKhoanServlet", urlPatterns = {"/dangnhap", "/dangky", "/dangxuat", "/taikhoan"})
public class TaiKhoanServlet extends HttpServlet {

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
            out.println("<title>Servlet TaiKhoanServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet TaiKhoanServlet at " + request.getContextPath() + "</h1>");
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
        String path = request.getServletPath();
        HttpSession session = request.getSession();
        
        if (path.equals("/dangxuat")) {
            session.invalidate();
            response.sendRedirect("home");
            return;
        }

        User currentUser = (User) session.getAttribute("user");

        if (path.equals("/taikhoan")) {
            if (currentUser == null) {
                response.sendRedirect("dangnhap");
                return;
            }
            
            String action = request.getParameter("action");
            if (action == null) action = "profile";

            if (action.equals("naptien")) {
                request.setAttribute("isProfile", false);
                request.setAttribute("page", "naptien");
                request.getRequestDispatcher("/views/taikhoan.jsp").include(request, response);
            }
            else if (action.equals("xacnhan_naptien")) {
                String status = request.getParameter("status");
                String amountStr = request.getParameter("amount");
                
                if ("success".equals(status) && amountStr != null) {
                    try {
                        BigDecimal amount = new BigDecimal(amountStr);
                        Database.getUserDao().updateBalance(currentUser.getId(), amount);
                        if(currentUser.getBalance() == null) currentUser.setBalance(BigDecimal.ZERO);
                        currentUser.setBalance(currentUser.getBalance().add(amount));
                        session.setAttribute("user", currentUser);
                        
                        request.setAttribute("success", "Nạp thành công " + amountStr + "đ vào ví!");
                    } catch (Exception e) {
                        request.setAttribute("error", "Lỗi hệ thống khi cộng tiền.");
                    }
                } else {
                    request.setAttribute("error", "Giao dịch nạp tiền đã bị hủy hoặc thất bại.");
                }
                request.setAttribute("isProfile", false);
                request.setAttribute("page", "naptien");
                request.getRequestDispatcher("/views/taikhoan.jsp").include(request, response);
            }

            else if (action.equals("donhang")) {
                List<Order> list = Database.getOrderDao().findOrdersByUserId(currentUser.getId());
                request.setAttribute("listOrder", list);
                request.setAttribute("isProfile", false);
                request.getRequestDispatcher("/views/taikhoan.jsp").include(request, response);
            } 
            else if (action.equals("chitietdonhang")) {
                int id = Integer.parseInt(request.getParameter("id"));
                Order order = Database.getOrderDao().findOrderById(id);
                if (order != null && order.getUserId() == currentUser.getId()) {
                    List<OrderDetail> details = Database.getOrderDao().findDetailsByOrderId(id);
                    request.setAttribute("order", order);
                    request.setAttribute("details", details);
                    request.getRequestDispatcher("/views/taikhoan_chitietdonhang.jsp").include(request, response);
                } else {
                    response.sendRedirect("taikhoan?action=donhang");
                }
            }
            else if (action.equals("huy_donhang")) {
                int id = Integer.parseInt(request.getParameter("id"));
                Order order = Database.getOrderDao().findOrderById(id);
                if (order != null && order.getUserId() == currentUser.getId() && "Đang xử lý".equals(order.getStatus())) {
                    boolean isPaidByWallet = order.getNote() != null && order.getNote().contains("[Đã thanh toán qua Ví]");
                    if (isPaidByWallet) {
                        BigDecimal refundAmount = order.getTotalMoney();
                        boolean refundSuccess = Database.getUserDao().updateBalance(currentUser.getId(), refundAmount);
                        if (refundSuccess) {
                            if(currentUser.getBalance() == null) currentUser.setBalance(BigDecimal.ZERO);
                            currentUser.setBalance(currentUser.getBalance().add(refundAmount));
                            session.setAttribute("user", currentUser);
                        }
                    }
                    Database.getOrderDao().updateOrderStatus(id, "Đã hủy");
                }
                response.sendRedirect("taikhoan?action=chitietdonhang&id=" + id);
            }
            else { 
                request.setAttribute("isProfile", true);
                request.getRequestDispatcher("/views/taikhoan.jsp").include(request, response);
            }
            
            return;
        }

        if (path.equals("/dangnhap") || path.equals("/dangky")) {
            if (currentUser != null) {
                response.sendRedirect("taikhoan");
                return;
            }
            request.setAttribute("activeTab", path.equals("/dangky") ? "register" : "login");
            request.getRequestDispatcher("/views/dangnhap.jsp").include(request, response);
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
        
        if ("login".equals(action)) {
            User user = Database.getUserDao().login(request.getParameter("email"), request.getParameter("password"));
            if (user != null) {
                request.getSession().setAttribute("user", user);
                if ("admin".equals(user.getRole())) response.sendRedirect("admin/dashboard");
                else response.sendRedirect("home");
            } else {
                request.setAttribute("error", "Sai email hoặc mật khẩu!");
                request.setAttribute("activeTab", "login");
                request.getRequestDispatcher("/views/dangnhap.jsp").include(request, response);
            }
        } else if ("register".equals(action)) {
            User u = new User();
            u.setFullName(request.getParameter("fullname"));
            u.setEmail(request.getParameter("email"));
            u.setPhone(request.getParameter("phone"));
            u.setAddress(request.getParameter("address"));
            u.setPassword(request.getParameter("password"));
            
            if (Database.getUserDao().register(u)) {
                request.setAttribute("success", "Đăng ký thành công!");
                request.setAttribute("activeTab", "login");
            } else {
                request.setAttribute("error", "Đăng ký thất bại (Email có thể đã tồn tại)!");
                request.setAttribute("activeTab", "register");
            }
            request.getRequestDispatcher("/views/dangnhap.jsp").include(request, response);
        }
        else if ("naptien".equals(action)) {
            HttpSession session = request.getSession();
            User u = (User) session.getAttribute("user");
            if (u != null) {
                try {
                    String amountStr = request.getParameter("amount");
                    BigDecimal amount = new BigDecimal(amountStr); 
                    if (amount.compareTo(new BigDecimal("10000")) >= 0) {
                        Database.getUserDao().updateBalance(u.getId(), amount);
                        if(u.getBalance() == null) u.setBalance(BigDecimal.ZERO);
                        u.setBalance(u.getBalance().add(amount));
                        session.setAttribute("user", u); // Lưu lại vào session
                        
                        request.setAttribute("success", "Đã nạp thành công " + amountStr + "đ vào ví!");
                    } else {
                        request.setAttribute("error", "Số tiền nạp tối thiểu là 10.000đ");
                    }
                } catch (Exception e) {
                    request.setAttribute("error", "Lỗi xử lý nạp tiền: " + e.getMessage());
                }
                
                request.setAttribute("isProfile", false);
                request.setAttribute("page", "naptien");
                request.getRequestDispatcher("/views/taikhoan.jsp").include(request, response);
            } else {
                response.sendRedirect("dangnhap");
            }
        } else if ("update_profile".equals(action)) {
            HttpSession session = request.getSession();
            User u = (User) session.getAttribute("user");
            if (u != null) {
                u.setFullName(request.getParameter("fullname"));
                u.setPhone(request.getParameter("phone"));
                u.setAddress(request.getParameter("address"));
                Database.getUserDao().updateUser(u);
                session.setAttribute("user", u);
                response.sendRedirect("taikhoan?action=profile");
            }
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
