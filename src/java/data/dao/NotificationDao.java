/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package data.dao;

import java.util.List;
import model.Notification;

/**
 *
 * @author dell
 */
public interface NotificationDao {
    void create(int userId, String content);
    List<Notification> getByUserId(int userId);
    int countUnread(int userId);
    void markAsRead(int userId);
}
