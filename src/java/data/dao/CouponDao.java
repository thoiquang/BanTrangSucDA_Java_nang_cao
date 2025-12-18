/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package data.dao;

import java.util.List;
import model.Coupon;

/**
 *
 * @author dell
 */
public interface CouponDao {
    public Coupon findByCode(String code);
    public boolean updateUsage(int id);
    public List<Coupon> findAll();
    public Coupon findById(int id);
    public boolean insert(Coupon c);
    public boolean update(Coupon c);
    public boolean delete(int id);
}
