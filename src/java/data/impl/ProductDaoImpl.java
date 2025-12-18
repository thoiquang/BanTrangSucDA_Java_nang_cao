/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package data.impl;

import data.dao.ProductDao;
import data.utils.DBUtils;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import model.Product;
import model.Category;
import model.Review;
/**
 *
 * @author dell
 */
public class ProductDaoImpl implements ProductDao {
    private Product createProduct(ResultSet rs) throws Exception {
        Product p = new Product();
        p.setId(rs.getInt("id"));
        p.setName(rs.getString("name"));
        p.setCategoryId(rs.getInt("category_id"));
        p.setPrice(rs.getBigDecimal("price"));
        p.setPromotionPrice(rs.getBigDecimal("promotion_price"));
        p.setQuantity(rs.getInt("quantity"));
        p.setImage(rs.getString("image"));
        p.setFeatured(rs.getBoolean("is_featured"));
        p.setShortDescription(rs.getString("short_description"));
        p.setLongDescription(rs.getString("long_description"));
        return p;
    }

    @Override
    public List<Product> findAllProduct() {
        List<Product> list = new ArrayList<>();
        String sql = "SELECT * FROM Product ORDER BY id DESC";
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            while (rs.next()) list.add(createProduct(rs));
        } catch (Exception e) {}
        return list;
    }

    @Override
    public List<Category> findAllCategories() {
        List<Category> list = new ArrayList<>();
        String sql = "SELECT * FROM Category";
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            while (rs.next()) {
                Category c = new Category();
                c.setId(rs.getInt("id"));
                c.setName(rs.getString("name"));
                list.add(c);
            }
        } catch (Exception e) {}
        return list;
    }

    @Override
    public Product findProduct(int id) {
        String sql = "SELECT * FROM Product WHERE id = ?";
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, id);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) return createProduct(rs);
            }
        } catch (Exception e) {}
        return null;
    }

    @Override
    public List<Product> findFeaturedProducts(int limit) {
        List<Product> list = new ArrayList<>();
        String sql = "SELECT * FROM Product WHERE is_featured = 1 LIMIT ?";
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, limit);
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) list.add(createProduct(rs));
            }
        } catch (Exception e) {}
        return list;
    }

    @Override
    public List<Product> findProductsByCategory(int categoryId, int offset, int limit) {
        List<Product> list = new ArrayList<>();
        String sql = "SELECT * FROM Product WHERE category_id = ?";
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, categoryId);
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) list.add(createProduct(rs));
            }
        } catch (Exception e) {}
        return list;
    }

    @Override
    public boolean insertProduct(Product p) {
        String sql = "INSERT INTO Product (name, category_id, price, promotion_price, quantity, image, short_description, long_description, is_featured) VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, p.getName());
            stmt.setInt(2, p.getCategoryId());
            stmt.setBigDecimal(3, p.getPrice());
            stmt.setBigDecimal(4, p.getPromotionPrice());
            stmt.setInt(5, p.getQuantity());
            stmt.setString(6, p.getImage());
            stmt.setString(7, p.getShortDescription());
            stmt.setString(8, p.getLongDescription());
            stmt.setBoolean(9, p.isFeatured());
            return stmt.executeUpdate() > 0;
        } catch (Exception e) {}
        return false;
    }

    @Override
    public boolean updateProduct(Product p) {
        String sql = "UPDATE Product SET name=?, category_id=?, price=?, promotion_price=?, quantity=?, image=?, short_description=?, long_description=?, is_featured=? WHERE id=?";
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, p.getName());
            stmt.setInt(2, p.getCategoryId());
            stmt.setBigDecimal(3, p.getPrice());
            stmt.setBigDecimal(4, p.getPromotionPrice());
            stmt.setInt(5, p.getQuantity());
            stmt.setString(6, p.getImage());
            stmt.setString(7, p.getShortDescription());
            stmt.setString(8, p.getLongDescription());
            stmt.setBoolean(9, p.isFeatured());
            stmt.setInt(10, p.getId());
            return stmt.executeUpdate() > 0;
        } catch (Exception e) {}
        return false;
    }

    @Override
    public boolean deleteProduct(int id) {
        String sql = "DELETE FROM Product WHERE id=?";
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, id);
            return stmt.executeUpdate() > 0;
        } catch (Exception e) {}
        return false;
    }

    @Override
    public List<Product> searchProducts(String keyword) {
        List<Product> list = new ArrayList<>();
        String sql = "SELECT * FROM Product WHERE name LIKE ?";
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, "%" + keyword + "%");
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) list.add(createProduct(rs));
            }
        } catch (Exception e) {}
        return list;
    }

    @Override
    public int countProducts() {
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement stmt = conn.prepareStatement("SELECT COUNT(*) FROM Product");
             ResultSet rs = stmt.executeQuery()) {
            if (rs.next()) return rs.getInt(1);
        } catch (Exception e) {}
        return 0;
    }
    @Override
    public boolean insertReview(Review review) {
        // Tên bảng chữ thường 'reviews'
        String sql = "INSERT INTO reviews (user_id, product_id, rating, comment) VALUES (?, ?, ?, ?)";
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, review.getUserId());
            stmt.setInt(2, review.getProductId());
            stmt.setInt(3, review.getRating());
            stmt.setString(4, review.getComment());
            return stmt.executeUpdate() > 0;
        } catch (Exception e) { e.printStackTrace(); }
        return false;
    }

    @Override
    public List<Review> getReviewsByProductId(int productId) {
        List<Review> list = new ArrayList<>();
        String sql = "SELECT r.id, r.user_id, r.product_id, r.rating, r.comment, r.created_at, u.full_name " +
                     "FROM reviews r " +
                     "LEFT JOIN users u ON r.user_id = u.id " +
                     "WHERE r.product_id = ? " +
                     "ORDER BY r.created_at DESC";
        
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, productId);
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    Review r = new Review();
                    r.setId(rs.getInt("id")); 
                    r.setUserId(rs.getInt("user_id"));
                    r.setProductId(rs.getInt("product_id"));
                    r.setRating(rs.getInt("rating"));
                    r.setComment(rs.getString("comment"));
                    r.setCreatedAt(rs.getTimestamp("created_at"));
                    String name = rs.getString("full_name");
                    r.setUserFullName(name != null ? name : "Khách hàng"); 
                    list.add(r);
                }
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }
}