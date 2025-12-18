/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package data.impl;

import data.dao.NewsDao;
import data.utils.DBUtils;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;
import model.News;

public class NewsDaoImpl implements NewsDao {
    @Override
    public List<News> findAll() {
        List<News> list = new ArrayList<>();
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement stmt = conn.prepareStatement("SELECT * FROM News ORDER BY created_date DESC");
             ResultSet rs = stmt.executeQuery()) {
            while (rs.next()) {
                News n = new News();
                n.setId(rs.getInt("id"));
                n.setTitle(rs.getString("title"));
                n.setImage(rs.getString("image"));
                n.setShortDescription(rs.getString("short_description"));
                n.setCreatedDate(rs.getTimestamp("created_date"));
                n.setAuthor(rs.getString("author"));
                list.add(n);
            }
        } catch (Exception e) {}
        return list;
    }

    @Override
    public News findById(int id) {
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement stmt = conn.prepareStatement("SELECT * FROM News WHERE id = ?")) {
            stmt.setInt(1, id);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    News n = new News();
                    n.setId(rs.getInt("id"));
                    n.setTitle(rs.getString("title"));
                    n.setImage(rs.getString("image"));
                    n.setShortDescription(rs.getString("short_description"));
                    n.setContent(rs.getString("content"));
                    n.setCreatedDate(rs.getTimestamp("created_date"));
                    n.setAuthor(rs.getString("author"));
                    return n;
                }
            }
        } catch (Exception e) {}
        return null;
    }

    @Override
    public boolean insert(News n) {
        String sql = "INSERT INTO News (title, image, short_description, content, author) VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, n.getTitle());
            stmt.setString(2, n.getImage());
            stmt.setString(3, n.getShortDescription());
            stmt.setString(4, n.getContent());
            stmt.setString(5, n.getAuthor());
            return stmt.executeUpdate() > 0;
        } catch (Exception e) {}
        return false;
    }

    @Override
    public boolean update(News n) {
        String sql = "UPDATE News SET title=?, image=?, short_description=?, content=?, author=? WHERE id=?";
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, n.getTitle());
            stmt.setString(2, n.getImage());
            stmt.setString(3, n.getShortDescription());
            stmt.setString(4, n.getContent());
            stmt.setString(5, n.getAuthor());
            stmt.setInt(6, n.getId());
            return stmt.executeUpdate() > 0;
        } catch (Exception e) {}
        return false;
    }

    @Override
    public boolean delete(int id) {
        try (Connection conn = DBUtils.getConnection();
             PreparedStatement stmt = conn.prepareStatement("DELETE FROM News WHERE id=?")) {
            stmt.setInt(1, id);
            return stmt.executeUpdate() > 0;
        } catch (Exception e) {}
        return false;
    }
}