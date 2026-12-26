package com.foodiehub.dao;

import com.foodiehub.model.CartItem;
import com.foodiehub.model.Order;
import com.foodiehub.model.OrderItem;
import com.foodiehub.util.DBConnection;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;

/**
 * OrderDAO class
 * --------------
 * What it does: Saves new customer orders, reads order history, and updates order status.
 * Why it is needed: Handles two related tables (orders + order_items) safely using a transaction.
 */
public class OrderDAO {

    // CREATE: Places an order and saves all cart items inside one database transaction
    public int placeOrder(Order order, List<CartItem> cartItems) {
        String orderSql = "INSERT INTO orders (user_id, total_amount, delivery_address, phone, payment_method, status) "
                        + "VALUES (?, ?, ?, ?, ?, ?)";
        String itemSql = "INSERT INTO order_items (order_id, food_id, food_name, quantity, price) "
                       + "VALUES (?, ?, ?, ?, ?)";

        Connection con = null;
        try {
            con = DBConnection.getConnection();
            // Turn off auto-commit so both tables save together (or neither saves if an error happens)
            con.setAutoCommit(false);

            int newOrderId = 0;

            // Step 1: Insert main order row and get the generated order ID
            try (PreparedStatement psOrder = con.prepareStatement(orderSql, Statement.RETURN_GENERATED_KEYS)) {
                psOrder.setInt(1, order.getUserId());
                psOrder.setDouble(2, order.getTotalAmount());
                psOrder.setString(3, order.getDeliveryAddress());
                psOrder.setString(4, order.getPhone());
                psOrder.setString(5, order.getPaymentMethod());
                psOrder.setString(6, "Pending");
                psOrder.executeUpdate();

                try (ResultSet keys = psOrder.getGeneratedKeys()) {
                    if (keys.next()) {
                        newOrderId = keys.getInt(1);
                    }
                }
            }

            // Step 2: Insert every food item from the shopping cart into order_items
            try (PreparedStatement psItem = con.prepareStatement(itemSql)) {
                for (CartItem cartItem : cartItems) {
                    psItem.setInt(1, newOrderId);
                    psItem.setInt(2, cartItem.getFoodItem().getId());
                    psItem.setString(3, cartItem.getFoodItem().getName());
                    psItem.setInt(4, cartItem.getQuantity());
                    psItem.setDouble(5, cartItem.getFoodItem().getPrice());
                    psItem.executeUpdate();
                }
            }

            // Both steps succeeded, so save everything permanently
            con.commit();
            return newOrderId;

        } catch (SQLException e) {
            e.printStackTrace();
            // Undo partial changes if something failed
            if (con != null) {
                try {
                    con.rollback();
                } catch (SQLException ex) {
                    ex.printStackTrace();
                }
            }
            return -1;
        } finally {
            if (con != null) {
                try {
                    con.setAutoCommit(true);
                    con.close();
                } catch (SQLException e) {
                    e.printStackTrace();
                }
            }
        }
    }

    // READ: Get all orders placed by one specific customer
    public List<Order> getOrdersByUserId(int userId) {
        List<Order> orders = new ArrayList<>();
        String sql = "SELECT * FROM orders WHERE user_id = ? ORDER BY order_date DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    Order order = new Order();
                    order.setId(rs.getInt("id"));
                    order.setUserId(rs.getInt("user_id"));
                    order.setTotalAmount(rs.getDouble("total_amount"));
                    order.setDeliveryAddress(rs.getString("delivery_address"));
                    order.setPhone(rs.getString("phone"));
                    order.setPaymentMethod(rs.getString("payment_method"));
                    order.setStatus(rs.getString("status"));
                    order.setOrderDate(rs.getTimestamp("order_date"));
                    order.setItems(getOrderItems(con, order.getId()));
                    orders.add(order);
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return orders;
    }

    // READ: Get ALL orders from all customers (Admin view)
    public List<Order> getAllOrders() {
        List<Order> orders = new ArrayList<>();
        String sql = "SELECT o.*, u.full_name, u.email "
                   + "FROM orders o "
                   + "JOIN users u ON o.user_id = u.id "
                   + "ORDER BY o.order_date DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                Order order = new Order();
                order.setId(rs.getInt("id"));
                order.setUserId(rs.getInt("user_id"));
                order.setCustomerName(rs.getString("full_name"));
                order.setCustomerEmail(rs.getString("email"));
                order.setTotalAmount(rs.getDouble("total_amount"));
                order.setDeliveryAddress(rs.getString("delivery_address"));
                order.setPhone(rs.getString("phone"));
                order.setPaymentMethod(rs.getString("payment_method"));
                order.setStatus(rs.getString("status"));
                order.setOrderDate(rs.getTimestamp("order_date"));
                order.setItems(getOrderItems(con, order.getId()));
                orders.add(order);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return orders;
    }

    // Helper method: loads the food items belonging to one order
    private List<OrderItem> getOrderItems(Connection con, int orderId) throws SQLException {
        List<OrderItem> items = new ArrayList<>();
        String sql = "SELECT * FROM order_items WHERE order_id = ?";

        try (PreparedStatement ps = con.prepareStatement(sql)) {
            ps.setInt(1, orderId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    OrderItem item = new OrderItem();
                    item.setId(rs.getInt("id"));
                    item.setOrderId(rs.getInt("order_id"));
                    item.setFoodId(rs.getInt("food_id"));
                    item.setFoodName(rs.getString("food_name"));
                    item.setQuantity(rs.getInt("quantity"));
                    item.setPrice(rs.getDouble("price"));
                    items.add(item);
                }
            }
        }
        return items;
    }

    // UPDATE: Change order status (Admin)
    public boolean updateOrderStatus(int orderId, String newStatus) {
        String sql = "UPDATE orders SET status = ? WHERE id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, newStatus);
            ps.setInt(2, orderId);
            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // Count total orders (Admin Dashboard)
    public int countOrders() {
        String sql = "SELECT COUNT(*) FROM orders";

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

    // Calculate total revenue excluding Cancelled orders (Admin Dashboard)
    public double getTotalRevenue() {
        String sql = "SELECT COALESCE(SUM(total_amount), 0) FROM orders WHERE status <> 'Cancelled'";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            if (rs.next()) {
                return rs.getDouble(1);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0.0;
    }
}
