/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package data.dao;

import java.util.List;
import model.CartItem;
import model.User;
import model.Order;
import model.OrderDetail;
/**
 *
 * @author dell
 */
public interface OrderDao {
    public int createOrder(User user, List<CartItem> cart, String note, String fullname, String phone, String address, double totalMoney, double discountMoney);
    public List<Order> findAllOrders();
    public List<OrderDetail> findDetailsByOrderId(int orderId);
    public boolean updateOrderStatus(int orderId, String status);
    public Order findOrderById(int id);
    public List<Order> findOrdersByUserId(int userId);
    public int countOrders();
    public double sumTotalRevenue();
    public List<Order> findRecentOrders(int limit);
}
