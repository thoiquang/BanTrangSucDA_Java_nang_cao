/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package data.impl;

import data.dao.OrderDao;
import data.utils.DBUtils;
import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;
import model.CartItem;
import model.Order;
import model.OrderDetail;
import model.Product;
import model.User;

/**
 *
 * @author dell
 */
public class OrderDaoImpl implements OrderDao {
    @Override
    public int createOrder(User user, List<CartItem> cart, String note, String fullname, String phone, String address, double totalMoney, double discountMoney) {
        Connection conn = null;
        PreparedStatement stmt = null;
        ResultSet rs = null;
        int orderId = 0;
        try {
            conn = DBUtils.getConnection();
            conn.setAutoCommit(false);
            String sql = "INSERT INTO Orders (user_id, full_name, phone, address, note, total_money, discount_money) VALUES (?, ?, ?, ?, ?, ?, ?)";
            stmt = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS);
            stmt.setObject(1, user.getId());
            stmt.setString(2, fullname);
            stmt.setString(3, phone);
            stmt.setString(4, address);
            stmt.setString(5, note);
            stmt.setBigDecimal(6, BigDecimal.valueOf(totalMoney));
            stmt.setBigDecimal(7, BigDecimal.valueOf(discountMoney));
            stmt.executeUpdate();
            rs = stmt.getGeneratedKeys();
            if (rs.next()) orderId = rs.getInt(1);
            String sqlDetail = "INSERT INTO OrderDetails (order_id, product_id, price, quantity, total_price) VALUES (?, ?, ?, ?, ?)";
            PreparedStatement stmtDetail = conn.prepareStatement(sqlDetail);
            for (CartItem item : cart) {
                stmtDetail.setInt(1, orderId);
                stmtDetail.setInt(2, item.getProduct().getId());
                double price = (item.getProduct().getPromotionPrice() != null && item.getProduct().getPromotionPrice().doubleValue() > 0)
                        ? item.getProduct().getPromotionPrice().doubleValue() : item.getProduct().getPrice().doubleValue();
                stmtDetail.setBigDecimal(3, BigDecimal.valueOf(price));
                stmtDetail.setInt(4, item.getQuantity());
                stmtDetail.setBigDecimal(5, BigDecimal.valueOf(item.getTotalPrice()));
                stmtDetail.addBatch();
            }
            stmtDetail.executeBatch();
            conn.commit();
        } catch (Exception e) {
            try { if(conn != null) conn.rollback(); } catch(Exception ex) {}
            e.printStackTrace();
        } finally {
            DBUtils.closeQuietly(rs);
            DBUtils.closeQuietly(stmt);
            DBUtils.closeQuietly(conn);
        }
        return orderId;
    }

    @Override
    public List<Order> findAllOrders() {
        List<Order> list = new ArrayList<>();
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement stmt = conn.prepareStatement("SELECT * FROM Orders ORDER BY created_at DESC");
             ResultSet rs = stmt.executeQuery()) {
            while (rs.next()) {
                Order o = new Order();
                o.setId(rs.getInt("id"));
                o.setUserId(rs.getInt("user_id"));
                o.setFullName(rs.getString("full_name"));
                o.setPhone(rs.getString("phone"));
                o.setAddress(rs.getString("address"));
                o.setNote(rs.getString("note"));
                o.setTotalMoney(rs.getBigDecimal("total_money"));
                o.setDiscountMoney(rs.getBigDecimal("discount_money"));
                o.setStatus(rs.getString("status"));
                o.setCreatedAt(rs.getTimestamp("created_at"));
                list.add(o);
            }
        } catch (Exception e) {}
        return list;
    }

    @Override
    public List<OrderDetail> findDetailsByOrderId(int orderId) {
        List<OrderDetail> list = new ArrayList<>();
        String sql = "SELECT d.*, p.name, p.image FROM OrderDetails d JOIN Product p ON d.product_id = p.id WHERE d.order_id = ?";
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, orderId);
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    OrderDetail d = new OrderDetail();
                    d.setId(rs.getInt("id"));
                    d.setProductId(rs.getInt("product_id"));
                    d.setPrice(rs.getBigDecimal("price"));
                    d.setQuantity(rs.getInt("quantity"));
                    d.setTotalPrice(rs.getBigDecimal("total_price"));
                    Product p = new Product();
                    p.setId(rs.getInt("product_id"));
                    p.setName(rs.getString("name"));
                    p.setImage(rs.getString("image"));
                    d.setProduct(p);
                    list.add(d);
                }
            }
        } catch (Exception e) {}
        return list;
    }

    @Override
    public boolean updateOrderStatus(int orderId, String status) {
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement stmt = conn.prepareStatement("UPDATE Orders SET status = ? WHERE id = ?")) {
            stmt.setString(1, status);
            stmt.setInt(2, orderId);
            return stmt.executeUpdate() > 0;
        } catch (Exception e) {}
        return false;
    }

    @Override
    public Order findOrderById(int id) {
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement stmt = conn.prepareStatement("SELECT * FROM Orders WHERE id = ?")) {
            stmt.setInt(1, id);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    Order o = new Order();
                    o.setId(rs.getInt("id"));
                    o.setUserId(rs.getInt("user_id"));
                    o.setFullName(rs.getString("full_name"));
                    o.setPhone(rs.getString("phone"));
                    o.setAddress(rs.getString("address"));
                    o.setNote(rs.getString("note"));
                    o.setTotalMoney(rs.getBigDecimal("total_money"));
                    o.setDiscountMoney(rs.getBigDecimal("discount_money"));
                    o.setStatus(rs.getString("status"));
                    o.setCreatedAt(rs.getTimestamp("created_at"));
                    return o;
                }
            }
        } catch (Exception e) {}
        return null;
    }

    @Override
    public List<Order> findOrdersByUserId(int userId) {
        List<Order> list = new ArrayList<>();
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement stmt = conn.prepareStatement("SELECT * FROM Orders WHERE user_id = ? ORDER BY created_at DESC")) {
            stmt.setInt(1, userId);
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    Order o = new Order();
                    o.setId(rs.getInt("id"));
                    o.setTotalMoney(rs.getBigDecimal("total_money"));
                    o.setDiscountMoney(rs.getBigDecimal("discount_money"));
                    o.setStatus(rs.getString("status"));
                    o.setCreatedAt(rs.getTimestamp("created_at"));
                    list.add(o);
                }
            }
        } catch (Exception e) {}
        return list;
    }

    @Override
    public int countOrders() {
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement stmt = conn.prepareStatement("SELECT COUNT(*) FROM Orders");
             ResultSet rs = stmt.executeQuery()) {
            if (rs.next()) return rs.getInt(1);
        } catch (Exception e) {}
        return 0;
    }

    @Override
    public double sumTotalRevenue() {
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement stmt = conn.prepareStatement("SELECT SUM(total_money) FROM Orders WHERE status != 'Đã hủy'");
             ResultSet rs = stmt.executeQuery()) {
            if (rs.next()) return rs.getDouble(1);
        } catch (Exception e) {}
        return 0;
    }
    @Override
    public List<Order> findRecentOrders(int limit) {
        List<Order> list = new ArrayList<>();
        String sql = "SELECT * FROM orders ORDER BY created_at DESC LIMIT ?";
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, limit);
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    Order o = new Order();
                    o.setId(rs.getInt("id"));
                    o.setUserId(rs.getInt("user_id"));
                    o.setFullName(rs.getString("full_name"));
                    o.setPhone(rs.getString("phone"));
                    o.setAddress(rs.getString("address"));
                    o.setNote(rs.getString("note"));
                    o.setTotalMoney(rs.getBigDecimal("total_money"));
                    o.setDiscountMoney(rs.getBigDecimal("discount_money"));
                    o.setStatus(rs.getString("status"));
                    o.setCreatedAt(rs.getTimestamp("created_at"));
                    list.add(o);
                }
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }
}