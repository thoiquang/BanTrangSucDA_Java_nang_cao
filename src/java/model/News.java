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
public class News {
    private int id;
    private String title;
    private String image;
    private String shortDescription;
    private String content;
    private Timestamp createdDate;
    private String author;
    
    public News() {
        
    }

    public News(int id, String title, String image, String shortDescription, String content, Timestamp createdDate, String author) {
        this.id = id;
        this.title = title;
        this.image = image;
        this.shortDescription = shortDescription;
        this.content = content;
        this.createdDate = createdDate;
        this.author = author;
    }

    public int getId() {
        return id;
    }

    public String getTitle() {
        return title;
    }

    public String getImage() {
        return image;
    }

    public String getShortDescription() {
        return shortDescription;
    }

    public String getContent() {
        return content;
    }

    public Timestamp getCreatedDate() {
        return createdDate;
    }

    public String getAuthor() {
        return author;
    }

    public void setId(int id) {
        this.id = id;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public void setImage(String image) {
        this.image = image;
    }

    public void setShortDescription(String shortDescription) {
        this.shortDescription = shortDescription;
    }

    public void setContent(String content) {
        this.content = content;
    }

    public void setCreatedDate(Timestamp createdDate) {
        this.createdDate = createdDate;
    }

    public void setAuthor(String author) {
        this.author = author;
    }
    
    
}
