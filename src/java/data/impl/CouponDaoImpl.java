/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package data.impl;

import data.dao.CouponDao;
import data.utils.DBUtils;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import model.Coupon;

/**
 *
 * @author dell
 */
public class CouponDaoImpl implements CouponDao{
    @Override
    public Coupon findByCode(String code) {
        String sql = "SELECT * FROM coupons WHERE code = ? AND status = 1 AND (expiration_date >= CURDATE() OR expiration_date IS NULL) AND used_count < usage_limit";
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, code);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) return createCoupon(rs);
            }
        } catch (Exception e) { e.printStackTrace(); }
        return null;
    }

    @Override
    public boolean updateUsage(int id) {
        String sql = "UPDATE coupons SET used_count = used_count + 1 WHERE id = ?";
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, id);
            return stmt.executeUpdate() > 0;
        } catch (Exception e) { e.printStackTrace(); }
        return false;
    }

    private Coupon createCoupon(ResultSet rs) throws Exception {
        Coupon c = new Coupon();
        c.setId(rs.getInt("id"));
        c.setCode(rs.getString("code"));
        c.setDiscountPercent(rs.getInt("discount_percent"));
        c.setDiscountAmount(rs.getBigDecimal("discount_amount"));
        c.setMinOrderValue(rs.getBigDecimal("min_order_value"));
        c.setExpirationDate(rs.getDate("expiration_date"));
        c.setUsageLimit(rs.getInt("usage_limit"));
        c.setUsedCount(rs.getInt("used_count"));
        c.setStatus(rs.getBoolean("status"));
        return c;
    }

    @Override
    public List<Coupon> findAll() {
        List<Coupon> list = new ArrayList<>();
        String sql = "SELECT * FROM coupons ORDER BY id DESC";
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            while (rs.next()) list.add(createCoupon(rs));
        } catch (Exception e) {}
        return list;
    }
    @Override
    public Coupon findById(int id) {
        String sql = "SELECT * FROM coupons WHERE id = ?";
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, id);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) return createCoupon(rs);
            }
        } catch (Exception e) {}
        return null;
    }
    @Override
    public boolean insert(Coupon c) {
        String sql = "INSERT INTO coupons (code, discount_percent, discount_amount, min_order_value, expiration_date, usage_limit, status) VALUES (?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, c.getCode());
            stmt.setInt(2, c.getDiscountPercent());
            stmt.setBigDecimal(3, c.getDiscountAmount());
            stmt.setBigDecimal(4, c.getMinOrderValue());
            stmt.setDate(5, c.getExpirationDate());
            stmt.setInt(6, c.getUsageLimit());
            stmt.setBoolean(7, c.isStatus());
            return stmt.executeUpdate() > 0;
        } catch (Exception e) { e.printStackTrace(); }
        return false;
    }
    @Override
    public boolean update(Coupon c) {
        String sql = "UPDATE coupons SET code=?, discount_percent=?, discount_amount=?, min_order_value=?, expiration_date=?, usage_limit=?, status=? WHERE id=?";
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, c.getCode());
            stmt.setInt(2, c.getDiscountPercent());
            stmt.setBigDecimal(3, c.getDiscountAmount());
            stmt.setBigDecimal(4, c.getMinOrderValue());
            stmt.setDate(5, c.getExpirationDate());
            stmt.setInt(6, c.getUsageLimit());
            stmt.setBoolean(7, c.isStatus());
            stmt.setInt(8, c.getId());
            return stmt.executeUpdate() > 0;
        } catch (Exception e) {}
        return false;
    }
    @Override
    public boolean delete(int id) {
        String sql = "DELETE FROM coupons WHERE id=?";
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, id);
            return stmt.executeUpdate() > 0;
        } catch (Exception e) {}
        return false;
    }
}
