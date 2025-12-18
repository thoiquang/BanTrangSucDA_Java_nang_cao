/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package data.impl;

import data.dao.UserDao;
import data.utils.DBUtils;
import data.utils.MD5;
import java.math.BigDecimal;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import model.User;

/**
 *
 * @author dell
 */
public class UserDaoImpl implements UserDao {
    private User createUser(ResultSet rs) throws Exception {
        User u = new User();
        u.setId(rs.getInt("id"));
        u.setEmail(rs.getString("email"));
        u.setFullName(rs.getString("full_name"));
        u.setPhone(rs.getString("phone"));
        u.setAddress(rs.getString("address"));
        u.setRole(rs.getString("role"));
        u.setCreatedDate(rs.getTimestamp("created_date"));
        u.setBalance(rs.getBigDecimal("balance"));
        return u;
    }

    @Override
    public User login(String email, String password) {
        String sql = "SELECT * FROM Users WHERE email = ? AND password = ?";
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, email);
            stmt.setString(2, MD5.getMd5(password));
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) return createUser(rs);
            }
        } catch (Exception e) {}
        return null;
    }

    @Override
    public boolean register(User user) {
        String sql = "INSERT INTO Users (email, password, full_name, phone, address, role, balance) VALUES (?, ?, ?, ?, ?, 'customer', 0)";
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, user.getEmail());
            stmt.setString(2, MD5.getMd5(user.getPassword()));
            stmt.setString(3, user.getFullName());
            stmt.setString(4, user.getPhone());
            stmt.setString(5, user.getAddress());
            return stmt.executeUpdate() > 0;
        } catch (Exception e) {}
        return false;
    }

    @Override
    public boolean checkEmailExist(String email) {
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement stmt = conn.prepareStatement("SELECT id FROM Users WHERE email = ?")) {
            stmt.setString(1, email);
            try (ResultSet rs = stmt.executeQuery()) { return rs.next(); }
        } catch (Exception e) {}
        return false;
    }

    @Override
    public boolean updateUser(User user) {
        String sql = "UPDATE Users SET full_name=?, phone=?, address=? WHERE id=?";
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, user.getFullName());
            stmt.setString(2, user.getPhone());
            stmt.setString(3, user.getAddress());
            stmt.setInt(4, user.getId());
            return stmt.executeUpdate() > 0;
        } catch (Exception e) {}
        return false;
    }

    @Override
    public List<User> findAllUsers() {
        List<User> list = new ArrayList<>();
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement stmt = conn.prepareStatement("SELECT * FROM Users ORDER BY id DESC");
             ResultSet rs = stmt.executeQuery()) {
            while (rs.next()) list.add(createUser(rs));
        } catch (Exception e) {}
        return list;
    }

    @Override
    public boolean deleteUser(int id) {
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement stmt = conn.prepareStatement("DELETE FROM Users WHERE id=?")) {
            stmt.setInt(1, id);
            return stmt.executeUpdate() > 0;
        } catch (Exception e) {}
        return false;
    }

    @Override
    public int countUsers() {
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement stmt = conn.prepareStatement("SELECT COUNT(*) FROM Users WHERE role != 'admin'");
             ResultSet rs = stmt.executeQuery()) {
            if (rs.next()) return rs.getInt(1);
        } catch (Exception e) {}
        return 0;
    }
    @Override
    public boolean updateBalance(int userId, BigDecimal amount) { 
        String sql = "UPDATE Users SET balance = balance + ? WHERE id = ?";
        try (Connection conn = DBUtils.getConnection();
            PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setBigDecimal(1, amount);
            stmt.setInt(2, userId);
            return stmt.executeUpdate() > 0;
        } catch (Exception e) {}
        return false;
    }
    @Override
    public boolean napTienVaoVi(int userId, double soTien) {
        String sql = "UPDATE Users SET balance = balance + ? WHERE id = ?";
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setBigDecimal(1, BigDecimal.valueOf(soTien)); 
            ps.setInt(2, userId);
            return ps.executeUpdate() > 0;
        } catch (Exception e) {
            e.printStackTrace();
        }
        return false;
    }
    
}
