/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package data.dao;

import java.util.List;
import model.Product;
import model.Category;
import model.Review;

/**
 *
 * @author dell
 */
public interface ProductDao {
    public List<Product> findAllProduct();
    public List<Category> findAllCategories();
    public Product findProduct(int id);
    public List<Product> findFeaturedProducts(int limit);
    public List<Product> findProductsByCategory(int categoryId, int offset, int limit);
    public boolean insertProduct(Product product);
    public boolean updateProduct(Product product);
    public boolean deleteProduct(int id);
    public List<Product> searchProducts(String keyword);
    public int countProducts();
    public boolean insertReview(Review review);
    public List<Review> getReviewsByProductId(int productId);
}
    