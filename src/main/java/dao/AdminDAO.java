package dao;

import model.Admin;
import model.Product;
import model.User;
import utils.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * Data Access Object for Admin operations.
 * Handles authentication and dashboard statistics.
 */
public class AdminDAO {

    /**
     * Authenticates an admin by username and password.
     */
    public Admin login(String username, String password) {
        String sql = "SELECT * FROM admin WHERE username = ? AND password = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, username);
            ps.setString(2, password);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                Admin admin = new Admin();
                admin.setId(rs.getInt("id"));
                admin.setUsername(rs.getString("username"));
                return admin;
            }

        } catch (SQLException e) {
            System.err.println("Admin login error: " + e.getMessage());
        }

        return null;
    }

    /**
     * Returns total number of products.
     */
    public int countProducts() {
        return count("SELECT COUNT(*) FROM products");
    }

    /**
     * Returns total number of orders.
     */
    public int countOrders() {
        return count("SELECT COUNT(*) FROM orders");
    }

    /**
     * Returns total number of users.
     */
    public int countUsers() {
        return count("SELECT COUNT(*) FROM users");
    }

    /**
     * Returns total revenue from all orders.
     */
    public double totalRevenue() {
        String sql = "SELECT SUM(total) FROM orders";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            if (rs.next()) return rs.getDouble(1);

        } catch (SQLException e) {
            System.err.println("Revenue error: " + e.getMessage());
        }

        return 0;
    }

    /**
     * Returns all products for admin management.
     */
    public List<Product> getAllProducts() {
        List<Product> list = new ArrayList<>();
        String sql = "SELECT * FROM products ORDER BY date_added DESC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                list.add(new Product(
                        rs.getInt("id"),
                        rs.getString("name"),
                        rs.getString("description"),
                        rs.getDouble("price"),
                        rs.getInt("stock"),
                        rs.getString("image"),
                        rs.getString("category")
                ));
            }

        } catch (SQLException e) {
            System.err.println("Error fetching products: " + e.getMessage());
        }

        return list;
    }

    /**
     * Adds a new product to the database.
     */
    public boolean addProduct(String name, String description,
                              double price, int stock,
                              String image, String category) {
        String sql = "INSERT INTO products (name, description, price, stock, image, category) " +
                "VALUES (?, ?, ?, ?, ?, ?)";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, name);
            ps.setString(2, description);
            ps.setDouble(3, price);
            ps.setInt(4, stock);
            ps.setString(5, image);
            ps.setString(6, category);
            ps.executeUpdate();
            return true;

        } catch (SQLException e) {
            System.err.println("Error adding product: " + e.getMessage());
        }

        return false;
    }

    /**
     * Updates an existing product.
     */
    public boolean updateProduct(int id, String name, String description,
                                 double price, int stock,
                                 String image, String category) {
        String sql = "UPDATE products SET name=?, description=?, price=?, " +
                "stock=?, image=?, category=? WHERE id=?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, name);
            ps.setString(2, description);
            ps.setDouble(3, price);
            ps.setInt(4, stock);
            ps.setString(5, image);
            ps.setString(6, category);
            ps.setInt(7, id);
            ps.executeUpdate();
            return true;

        } catch (SQLException e) {
            System.err.println("Error updating product: " + e.getMessage());
        }

        return false;
    }

    /**
     * Deletes a product by ID.
     */
    public boolean deleteProduct(int id) {
        String sql = "DELETE FROM products WHERE id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);
            ps.executeUpdate();
            return true;

        } catch (SQLException e) {
            System.err.println("Error deleting product: " + e.getMessage());
        }

        return false;
    }

    /**
     * Returns all users.
     */
    public List<User> getAllUsers() {
        List<User> list = new ArrayList<>();
        String sql = "SELECT * FROM users ORDER BY date_reg DESC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                User user = new User();
                user.setId(rs.getInt("id"));
                user.setName(rs.getString("name"));
                user.setEmail(rs.getString("email"));
                list.add(user);
            }

        } catch (SQLException e) {
            System.err.println("Error fetching users: " + e.getMessage());
        }

        return list;
    }

    /**
     * Helper method to count rows from a query.
     */
    private int count(String sql) {
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            if (rs.next()) return rs.getInt(1);

        } catch (SQLException e) {
            System.err.println("Count error: " + e.getMessage());
        }

        return 0;
    }
}
