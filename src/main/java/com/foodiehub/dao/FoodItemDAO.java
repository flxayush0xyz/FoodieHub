package com.foodiehub.dao;

import com.foodiehub.model.FoodItem;
import com.foodiehub.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

/**
 * FoodItemDAO class
 * -----------------
 * What it does: Performs CRUD operations (Create, Read, Update, Delete) on food_items.
 * Why it is needed: Used by HomeServlet to show the menu, CartServlet to fetch prices,
 *                   and AdminFoodServlet to manage food items.
 */
public class FoodItemDAO {

    // Reads one row from ResultSet and converts it into a FoodItem object
    private FoodItem mapRow(ResultSet rs) throws SQLException {
        FoodItem item = new FoodItem();
        item.setId(rs.getInt("id"));
        item.setName(rs.getString("name"));
        item.setDescription(rs.getString("description"));
        item.setCategory(rs.getString("category"));
        item.setPrice(rs.getDouble("price"));
        item.setImageUrl(rs.getString("image_url"));
        item.setAvailable(rs.getBoolean("available"));
        item.setCreatedAt(rs.getTimestamp("created_at"));
        return item;
    }

    // READ: Get all available food items with optional category filter and search text
    public List<FoodItem> getAvailableFoodItems(String category, String searchText) {
        List<FoodItem> list = new ArrayList<>();
        StringBuilder sql = new StringBuilder("SELECT * FROM food_items WHERE available = TRUE");

        boolean hasCategory = (category != null && !category.trim().isEmpty() && !category.equals("All"));
        boolean hasSearch = (searchText != null && !searchText.trim().isEmpty());

        if (hasCategory) {
            sql.append(" AND category = ?");
        }
        if (hasSearch) {
            sql.append(" AND (name LIKE ? OR description LIKE ?)");
        }
        sql.append(" ORDER BY id ASC");

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql.toString())) {

            int index = 1;
            if (hasCategory) {
                ps.setString(index++, category.trim());
            }
            if (hasSearch) {
                String pattern = "%" + searchText.trim() + "%";
                ps.setString(index++, pattern);
                ps.setString(index++, pattern);
            }

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapRow(rs));
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    // READ: Get ALL food items (including unavailable ones) for the Admin panel
    public List<FoodItem> getAllFoodItems() {
        List<FoodItem> list = new ArrayList<>();
        String sql = "SELECT * FROM food_items ORDER BY id DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                list.add(mapRow(rs));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return list;
    }

    // READ: Get distinct food categories for the category filter buttons
    public List<String> getAllCategories() {
        List<String> categories = new ArrayList<>();
        String sql = "SELECT DISTINCT category FROM food_items WHERE available = TRUE ORDER BY category ASC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                categories.add(rs.getString("category"));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return categories;
    }

    // READ: Find a single food item by its ID
    public FoodItem getFoodItemById(int id) {
        String sql = "SELECT * FROM food_items WHERE id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapRow(rs);
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    // CREATE: Add a new food item (Admin)
    public boolean addFoodItem(FoodItem item) {
        String sql = "INSERT INTO food_items (name, description, category, price, image_url, available) "
                   + "VALUES (?, ?, ?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, item.getName());
            ps.setString(2, item.getDescription());
            ps.setString(3, item.getCategory());
            ps.setDouble(4, item.getPrice());
            ps.setString(5, item.getImageUrl());
            ps.setBoolean(6, item.isAvailable());

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // UPDATE: Edit an existing food item (Admin)
    public boolean updateFoodItem(FoodItem item) {
        String sql = "UPDATE food_items "
                   + "SET name = ?, description = ?, category = ?, price = ?, image_url = ?, available = ? "
                   + "WHERE id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, item.getName());
            ps.setString(2, item.getDescription());
            ps.setString(3, item.getCategory());
            ps.setDouble(4, item.getPrice());
            ps.setString(5, item.getImageUrl());
            ps.setBoolean(6, item.isAvailable());
            ps.setInt(7, item.getId());

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // DELETE: Remove a food item by ID (Admin)
    public boolean deleteFoodItem(int id) {
        String sql = "DELETE FROM food_items WHERE id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);
            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // Count total menu items (Admin Dashboard)
    public int countFoodItems() {
        String sql = "SELECT COUNT(*) FROM food_items";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            if (rs.next()) {
                return rs.getInt(1);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }
}
