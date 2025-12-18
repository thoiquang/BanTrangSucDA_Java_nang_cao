/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package data.dao;

import java.util.List;
import model.Message;
import model.User;

/**
 *
 * @author dell
 */
public interface MessageDao {
    public boolean insertMessage(Message msg);
    public List<Message> getMessagesByUserId(int userId);
    public List<User> getUsersWhoMessaged();
    public void markAsRead(int userId);
}
