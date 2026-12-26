package com.foodiehub.model;

import java.sql.Timestamp;
import java.util.ArrayList;
import java.util.List;

/**
 * Order model class
 * -----------------
 * What it does: Stores one customer order along with its ordered food items.
 * Why it is needed: Used to display order history to customers and manage orders for admin.
 */
public class Order {

    private int id;
    private int userId;
    private String customerName;   // Filled using SQL JOIN for admin display
    private String customerEmail;  // Filled using SQL JOIN for admin display
    private double totalAmount;
    private String deliveryAddress;
    private String phone;
    private String paymentMethod;  // e.g., "Cash on Delivery" or "UPI"
    private String status;         // Pending, Preparing, Out for Delivery, Delivered, Cancelled
    private Timestamp orderDate;
    private List<OrderItem> items = new ArrayList<>();

    public Order() {
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public int getUserId() {
        return userId;
    }

    public void setUserId(int userId) {
        this.userId = userId;
    }

    public String getCustomerName() {
        return customerName;
    }

    public void setCustomerName(String customerName) {
        this.customerName = customerName;
    }

    public String getCustomerEmail() {
        return customerEmail;
    }

    public void setCustomerEmail(String customerEmail) {
        this.customerEmail = customerEmail;
    }

    public double getTotalAmount() {
        return totalAmount;
    }

    public void setTotalAmount(double totalAmount) {
        this.totalAmount = totalAmount;
    }

    public String getDeliveryAddress() {
        return deliveryAddress;
    }

    public void setDeliveryAddress(String deliveryAddress) {
        this.deliveryAddress = deliveryAddress;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public String getPaymentMethod() {
        return paymentMethod;
    }

    public void setPaymentMethod(String paymentMethod) {
        this.paymentMethod = paymentMethod;
    }

    public String getStatus() {
        return status;
    }

    public void setStatus(String status) {
        this.status = status;
    }

    public Timestamp getOrderDate() {
        return orderDate;
    }

    public void setOrderDate(Timestamp orderDate) {
        this.orderDate = orderDate;
    }

    public List<OrderItem> getItems() {
        return items;
    }

    public void setItems(List<OrderItem> items) {
        this.items = items;
    }
}
