/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import data.dao.Database;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.PrintWriter;
import model.CartItem;
import model.Product;

/**
 *
 * @author dell
 */
@WebServlet(name = "GioHangServlet", urlPatterns = {"/giohang"})
public class GioHangServlet extends HttpServlet {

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
            out.println("<title>Servlet GioHangServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet GioHangServlet at " + request.getContextPath() + "</h1>");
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
        if (action == null) action = "view";
        HttpSession session = request.getSession();
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
        if (cart == null) cart = new ArrayList<>();
        if (action.equals("add")) {
            int id = Integer.parseInt(request.getParameter("id"));
            addToCart(cart, id);
            session.setAttribute("cart", cart);
            String mode = request.getParameter("mode");
            if ("buy_now".equals(mode)) {
                response.sendRedirect("giohang");
            } else {
                String referer = request.getHeader("referer");
                if (referer != null) {
                    response.sendRedirect(referer);
                } else {
                    response.sendRedirect("cuahang");
                }
            }
            return;
        } 
        else if (action.equals("update")) {
            int id = Integer.parseInt(request.getParameter("id"));
            int quantity = Integer.parseInt(request.getParameter("quantity"));
            updateCart(cart, id, quantity);
            session.setAttribute("cart", cart);
            response.sendRedirect("giohang");
            return;
        } else if (action.equals("delete")) {
            int id = Integer.parseInt(request.getParameter("id"));
            deleteFromCart(cart, id);
            session.setAttribute("cart", cart);
            response.sendRedirect("giohang");
            return;
        }
        double totalMoney = 0;
        for (CartItem item : cart) {
            totalMoney += item.getTotalPrice();
        }
        request.setAttribute("totalMoney", totalMoney);
        request.getRequestDispatcher("/views/giohang.jsp").include(request, response);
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
    private void addToCart(List<CartItem> cart, int id) {
        boolean exists = false;
        for (CartItem item : cart) {
            if (item.getProduct().getId() == id) {
                item.setQuantity(item.getQuantity() + 1);
                exists = true;
                break;
            }
        }
        if (!exists) {
            Product p = Database.getProductDao().findProduct(id);
            if (p != null) cart.add(new CartItem(p, 1));
        }
    }
    private void updateCart(List<CartItem> cart, int id, int quantity) {
        for (CartItem item : cart) {
            if (item.getProduct().getId() == id) {
                if (quantity > 0) item.setQuantity(quantity);
                else cart.remove(item);
                break;
            }
        }
    }
    private void deleteFromCart(List<CartItem> cart, int id) {
        cart.removeIf(item -> item.getProduct().getId() == id);
    }
    @Override
    public String getServletInfo() {
        return "Short description";
    }// </editor-fold>

}
