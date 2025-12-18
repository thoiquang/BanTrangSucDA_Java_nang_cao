/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package data.impl;

import data.dao.MessageDao;
import data.utils.DBUtils;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import model.Message;
import model.User;

/**
 *
 * @author dell
 */
public class MessageDaoImpl implements MessageDao{
    @Override
    public boolean insertMessage(Message msg) {
        String sql = "INSERT INTO messages (user_id, message, is_admin_reply, is_read) VALUES (?, ?, ?, ?)";
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, msg.getUserId());
            stmt.setString(2, msg.getMessage());
            stmt.setBoolean(3, msg.isAdminReply());
            stmt.setBoolean(4, false);
            return stmt.executeUpdate() > 0;
        } catch (Exception e) { e.printStackTrace(); }
        return false;
    }

    @Override
    public List<Message> getMessagesByUserId(int userId) {
        List<Message> list = new ArrayList<>();
        String sql = "SELECT * FROM messages WHERE user_id = ? ORDER BY created_at ASC";
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, userId);
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    Message m = new Message();
                    m.setId(rs.getInt("id"));
                    m.setUserId(rs.getInt("user_id"));
                    m.setMessage(rs.getString("message"));
                    m.setAdminReply(rs.getBoolean("is_admin_reply"));
                    m.setCreatedAt(rs.getTimestamp("created_at"));
                    list.add(m);
                }
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }

    @Override
    public List<User> getUsersWhoMessaged() {
        List<User> list = new ArrayList<>();
        String sql = "SELECT DISTINCT u.id, u.full_name, u.email FROM users u JOIN messages m ON u.id = m.user_id ORDER BY m.created_at DESC";
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql);
             ResultSet rs = stmt.executeQuery()) {
            List<Integer> addedIds = new ArrayList<>();
            while (rs.next()) {
                int id = rs.getInt("id");
                if(!addedIds.contains(id)){
                    User u = new User();
                    u.setId(id);
                    u.setFullName(rs.getString("full_name"));
                    u.setEmail(rs.getString("email"));
                    list.add(u);
                    addedIds.add(id);
                }
            }
        } catch (Exception e) { e.printStackTrace(); }
        return list;
    }
    
    @Override
    public void markAsRead(int userId) {
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement stmt = conn.prepareStatement("UPDATE messages SET is_read = 1 WHERE user_id = ? AND is_admin_reply = 0")) {
            stmt.setInt(1, userId);
            stmt.executeUpdate();
        } catch (Exception e) {}
    }
}
