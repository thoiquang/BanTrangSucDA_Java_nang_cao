/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package data.dao;

import java.util.List;
import model.News;
/**
 *
 * @author dell
 */
public interface NewsDao {
    public List<News> findAll();
    public News findById(int id);
    public boolean insert(News news);
    public boolean update(News news);
    public boolean delete(int id);
}
