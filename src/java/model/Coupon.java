/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

import java.sql.Date;
import java.math.BigDecimal;

/**
 *
 * @author dell
 */
public class Coupon {
    private int id;
    private String code;
    private int discountPercent;
    private BigDecimal discountAmount;
    private BigDecimal minOrderValue;
    private Date expirationDate;
    private int usageLimit;
    private int usedCount;
    private boolean status;
    
    public Coupon() {
    
    }

    public Coupon(int id, String code, int discountPercent, BigDecimal discountAmount, BigDecimal minOrderValue, Date expirationDate, int usageLimit, int usedCount, boolean status) {
        this.id = id;
        this.code = code;
        this.discountPercent = discountPercent;
        this.discountAmount = discountAmount;
        this.minOrderValue = minOrderValue;
        this.expirationDate = expirationDate;
        this.usageLimit = usageLimit;
        this.usedCount = usedCount;
        this.status = status;
    }

    public int getId() {
        return id;
    }

    public String getCode() {
        return code;
    }

    public int getDiscountPercent() {
        return discountPercent;
    }

    public BigDecimal getDiscountAmount() {
        return discountAmount;
    }

    public BigDecimal getMinOrderValue() {
        return minOrderValue;
    }

    public Date getExpirationDate() {
        return expirationDate;
    }

    public int getUsageLimit() {
        return usageLimit;
    }

    public int getUsedCount() {
        return usedCount;
    }

    public boolean isStatus() {
        return status;
    }

    public void setId(int id) {
        this.id = id;
    }

    public void setCode(String code) {
        this.code = code;
    }

    public void setDiscountPercent(int discountPercent) {
        this.discountPercent = discountPercent;
    }

    public void setDiscountAmount(BigDecimal discountAmount) {
        this.discountAmount = discountAmount;
    }

    public void setMinOrderValue(BigDecimal minOrderValue) {
        this.minOrderValue = minOrderValue;
    }

    public void setExpirationDate(Date expirationDate) {
        this.expirationDate = expirationDate;
    }

    public void setUsageLimit(int usageLimit) {
        this.usageLimit = usageLimit;
    }

    public void setUsedCount(int usedCount) {
        this.usedCount = usedCount;
    }

    public void setStatus(boolean status) {
        this.status = status;
    }

    
}
