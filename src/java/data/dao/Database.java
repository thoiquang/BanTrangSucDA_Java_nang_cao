/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package data.dao;

import data.impl.CategoryDaoImpl;
import data.impl.CouponDaoImpl;
import data.impl.ProductDaoImpl;
import data.impl.UserDaoImpl;
import data.impl.OrderDaoImpl;
import data.impl.NewsDaoImpl;
import data.impl.MessageDaoImpl;
import data.dao.MessageDao;
import data.impl.NotificationDaoImpl;

/**
 *
 * @author dell
 */
public class Database {
    private static final CategoryDao CATEGORY_DAO = new CategoryDaoImpl();
    private static final ProductDao PRODUCT_DAO = new ProductDaoImpl();
    private static final UserDao USER_DAO = new UserDaoImpl();
    private static final OrderDao ORDER_DAO = new OrderDaoImpl();
    private static final NewsDao NEWS_DAO = new NewsDaoImpl();
    private static final CouponDao COUPON_DAO = new CouponDaoImpl();
    private static final MessageDao MESSAGE_DAO = new MessageDaoImpl();
    private static final NotificationDao NOTIFICATION_DAO = new NotificationDaoImpl();
    public static CategoryDao getCategoryDao() {
        return CATEGORY_DAO;
    }
    public static ProductDao getProductDao() {
        return PRODUCT_DAO;
    }
    public static UserDao getUserDao() {
        return USER_DAO;
    }
    public static OrderDao getOrderDao() {
        return ORDER_DAO;
    }
    public static NewsDao getNewsDao() {
        return NEWS_DAO;
    }
    public static CouponDao getCouponDao() {
        return COUPON_DAO; 
    }
    public static MessageDao getMessageDao() {
        return MESSAGE_DAO; 
    }
    public static NotificationDao getNotificationDao() { 
        return NOTIFICATION_DAO; 
    }
}
