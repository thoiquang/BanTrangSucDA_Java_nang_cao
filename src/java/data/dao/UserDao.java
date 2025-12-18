/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package data.dao;

import java.math.BigDecimal;
import model.User;
import java.util.List;

/**
 *
 * @author dell
 */
public interface UserDao {
    public User login(String email, String password);
    public boolean register(User user);
    public boolean checkEmailExist(String email);
    public boolean updateUser(User user);
    public List<User> findAllUsers();
    public boolean deleteUser(int id);
    public int countUsers();
    public boolean updateBalance(int userId, BigDecimal amount);
    public boolean napTienVaoVi(int userId, double soTien);
    
}