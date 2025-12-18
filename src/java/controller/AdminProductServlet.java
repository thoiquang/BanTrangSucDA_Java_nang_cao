/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */
package controller;

import data.dao.Database;
import java.io.IOException;
import java.math.BigDecimal;
import java.nio.file.Paths;
import java.util.List;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.MultipartConfig;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.Part;
import java.io.PrintWriter;
import model.Category;
import model.Product;
/**
 *
 * @author dell
 */
@WebServlet(name = "AdminProductServlet", urlPatterns = {"/admin/sanpham"})
@MultipartConfig(fileSizeThreshold = 1024 * 1024 * 2, maxFileSize = 1024 * 1024 * 10, maxRequestSize = 1024 * 1024 * 50)
public class AdminProductServlet extends HttpServlet {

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
            out.println("<title>Servlet AdminProductServlet</title>");
            out.println("</head>");
            out.println("<body>");
            out.println("<h1>Servlet AdminProductServlet at " + request.getContextPath() + "</h1>");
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
            List<Category> cats = Database.getProductDao().findAllCategories();
            request.setAttribute("listCategory", cats);
            request.setAttribute("isForm", true);
            request.getRequestDispatcher("/views/admin_sanpham.jsp").include(request, response);
        } else if ("edit".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            Product p = Database.getProductDao().findProduct(id);
            List<Category> cats = Database.getProductDao().findAllCategories();
            request.setAttribute("product", p);
            request.setAttribute("listCategory", cats);
            request.setAttribute("isForm", true);
            request.getRequestDispatcher("/views/admin_sanpham.jsp").include(request, response);
        } else if ("delete".equals(action)) {
            int id = Integer.parseInt(request.getParameter("id"));
            Database.getProductDao().deleteProduct(id);
            response.sendRedirect("sanpham");
        } else {
            List<Product> list = Database.getProductDao().findAllProduct();
            request.setAttribute("listProduct", list);
            request.setAttribute("isForm", false);
            request.getRequestDispatcher("/views/admin_sanpham.jsp").include(request, response);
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
        
        String name = request.getParameter("name");
        int cateId = Integer.parseInt(request.getParameter("category_id"));
        BigDecimal price = new BigDecimal(request.getParameter("price"));
        String promoStr = request.getParameter("promotion_price");
        BigDecimal promo = (promoStr != null && !promoStr.isEmpty()) ? new BigDecimal(promoStr) : BigDecimal.ZERO;
        int qty = Integer.parseInt(request.getParameter("quantity"));
        String shortDesc = request.getParameter("short_description");
        String longDesc = request.getParameter("long_description");
        boolean isFeatured = request.getParameter("is_featured") != null;
        
        String image = uploadFile(request);
        String oldImage = request.getParameter("old_image");
        if (image == null && oldImage != null) image = oldImage;
        if (image == null) image = "no-image.png";

        Product p = new Product();
        p.setName(name); p.setCategoryId(cateId); p.setPrice(price); p.setPromotionPrice(promo);
        p.setQuantity(qty); p.setShortDescription(shortDesc); p.setLongDescription(longDesc);
        p.setFeatured(isFeatured); p.setImage(image);

        if ("update".equals(action)) {
            p.setId(Integer.parseInt(request.getParameter("id")));
            Database.getProductDao().updateProduct(p);
        } else {
            Database.getProductDao().insertProduct(p);
        }
        response.sendRedirect("sanpham");
    }

    /**
     * Returns a short description of the servlet.
     *
     * @return a String containing servlet description
     */
    private String uploadFile(HttpServletRequest request) {
        try {
            Part filePart = request.getPart("image");
            if (filePart != null && filePart.getSize() > 0) {
                String fileName = "prod_" + System.currentTimeMillis() + ".jpg";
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
