/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package model;

import java.math.BigDecimal;
import java.sql.Timestamp;

/**
 *
 * @author dell
 */
public class Product {
    private int id;
    private String name;
    private int categoryId;
    private String shortDescription;
    private String longDescription;
    private BigDecimal price;
    private BigDecimal promotionPrice;
    private int quantity;
    private String image;
    private boolean featured;
    private Timestamp createdDate;
    
    public Product() {
    }

    public Product(int id, String name, int categoryId, String shortDescription, String longDescription, BigDecimal price, BigDecimal promotionPrice, int quantity, String image, boolean featured, Timestamp createdDate) {
        this.id = id;
        this.name = name;
        this.categoryId = categoryId;
        this.shortDescription = shortDescription;
        this.longDescription = longDescription;
        this.price = price;
        this.promotionPrice = promotionPrice;
        this.quantity = quantity;
        this.image = image;
        this.featured = featured;
        this.createdDate = createdDate;
    }

    public int getId() {
        return id;
    }

    public String getName() {
        return name;
    }

    public int getCategoryId() {
        return categoryId;
    }

    public String getShortDescription() {
        return shortDescription;
    }

    public String getLongDescription() {
        return longDescription;
    }

    public BigDecimal getPrice() {
        return price;
    }

    public BigDecimal getPromotionPrice() {
        return promotionPrice;
    }

    public int getQuantity() {
        return quantity;
    }

    public String getImage() {
        return image;
    }

    public boolean isFeatured() {
        return featured;
    }

    public Timestamp getCreatedDate() {
        return createdDate;
    }

    public void setId(int id) {
        this.id = id;
    }

    public void setName(String name) {
        this.name = name;
    }

    public void setCategoryId(int categoryId) {
        this.categoryId = categoryId;
    }

    public void setShortDescription(String shortDescription) {
        this.shortDescription = shortDescription;
    }

    public void setLongDescription(String longDescription) {
        this.longDescription = longDescription;
    }

    public void setPrice(BigDecimal price) {
        this.price = price;
    }

    public void setPromotionPrice(BigDecimal promotionPrice) {
        this.promotionPrice = promotionPrice;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }

    public void setImage(String image) {
        this.image = image;
    }

    public void setFeatured(boolean featured) {
        this.featured = featured;
    }

    public void setCreatedDate(Timestamp createdDate) {
        this.createdDate = createdDate;
    }

    
}
