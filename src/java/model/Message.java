/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;
import java.sql.Timestamp;

/**
 *
 * @author dell
 */
public class Message {
    private int id;
    private int userId;
    private String message;
    private boolean adminReply;
    private boolean isRead;
    private Timestamp createdAt;
    private String userFullName;

    public Message() {
    
    }

    public Message(int id, int userId, String message, boolean adminReply, boolean isRead, Timestamp createdAt, String userFullName) {
        this.id = id;
        this.userId = userId;
        this.message = message;
        this.adminReply = adminReply;
        this.isRead = isRead;
        this.createdAt = createdAt;
        this.userFullName = userFullName;
    }

    public int getId() {
        return id;
    }

    public int getUserId() {
        return userId;
    }

    public String getMessage() {
        return message;
    }

    public boolean isAdminReply() {
        return adminReply;
    }

    public boolean isIsRead() {
        return isRead;
    }

    public Timestamp getCreatedAt() {
        return createdAt;
    }

    public String getUserFullName() {
        return userFullName;
    }

    public void setId(int id) {
        this.id = id;
    }

    public void setUserId(int userId) {
        this.userId = userId;
    }

    public void setMessage(String message) {
        this.message = message;
    }

    public void setAdminReply(boolean adminReply) {
        this.adminReply = adminReply;
    }

    public void setIsRead(boolean isRead) {
        this.isRead = isRead;
    }

    public void setCreatedAt(Timestamp createdAt) {
        this.createdAt = createdAt;
    }

    public void setUserFullName(String userFullName) {
        this.userFullName = userFullName;
    }

    
    
}
