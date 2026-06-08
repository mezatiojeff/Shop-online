package dao;

import model.Product;
import utils.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

/**
 * Data Access Object for the Wishlist entity.
 * Handles all SQL queries related to the 'wishlist' table.
 */
public class WishlistDAO {

    /**
     * Adds a product to the user's wishlist.
     * If already in wishlist, does nothing (UNIQUE constraint).
     */
    public boolean addToWishlist(int userId, int productId) {
        String sql = "INSERT IGNORE INTO wishlist (user_id, product_id) VALUES (?, ?)";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, userId);
            ps.setInt(2, productId);
            ps.executeUpdate();
            return true;

        } catch (SQLException e) {
            System.err.println("Error adding to wishlist: " + e.getMessage());
        }

        return false;
    }

    /**
     * Removes a product from the user's wishlist.
     */
    public boolean removeFromWishlist(int userId, int productId) {
        String sql = "DELETE FROM wishlist WHERE user_id = ? AND product_id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, userId);
            ps.setInt(2, productId);
            ps.executeUpdate();
            return true;

        } catch (SQLException e) {
            System.err.println("Error removing from wishlist: " + e.getMessage());
        }

        return false;
    }

    /**
     * Checks if a product is already in the user's wishlist.
     */
    public boolean isInWishlist(int userId, int productId) {
        String sql = "SELECT id FROM wishlist WHERE user_id = ? AND product_id = ?";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, userId);
            ps.setInt(2, productId);
            ResultSet rs = ps.executeQuery();
            return rs.next();

        } catch (SQLException e) {
            System.err.println("Error checking wishlist: " + e.getMessage());
        }

        return false;
    }

    /**
     * Gets all wishlist products for a user.
     */
    public List<Product> getWishlist(int userId) {
        List<Product> products = new ArrayList<>();
        String sql = "SELECT p.* FROM products p " +
                "JOIN wishlist w ON p.id = w.product_id " +
                "WHERE w.user_id = ? ORDER BY w.date_added DESC";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                products.add(new Product(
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
            System.err.println("Error fetching wishlist: " + e.getMessage());
        }

        return products;
    }
}
