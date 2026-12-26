package com.foodiehub.model;

import java.sql.Timestamp;

/**
 * User model class
 * ----------------
 * What it does: Stores data for one user (either CUSTOMER or ADMIN).
 * Why it is needed: Transfers user details cleanly between DAO, Servlet, and JSP.
 */
public class User {

    private int id;
    private String fullName;
    private String email;
    private String password;
    private String phone;
    private String address;
    private String role; // "CUSTOMER" or "ADMIN"
    private Timestamp createdAt;

    public User() {
    }

    public User(int id, String fullName, String email, String password,
                String phone, String address, String role) {
        this.id = id;
        this.fullName = fullName;
        this.email = email;
        this.password = password;
        this.phone = phone;
        this.address = address;
        this.role = role;
    }

    // Helper method to check if this user is an admin
    public boolean isAdmin() {
        return "ADMIN".equalsIgnoreCase(this.role);
    }

    // Helper method to check if this user is Admin or Staff
    public boolean isStaffOrAdmin() {
        return "ADMIN".equalsIgnoreCase(this.role) || "STAFF".equalsIgnoreCase(this.role);
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getFullName() {
        return fullName;
    }

    public void setFullName(String fullName) {
        this.fullName = fullName;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public String getPhone() {
        return phone;
    }

    public void setPhone(String phone) {
        this.phone = phone;
    }

    public String getAddress() {
        return address;
    }

    public void setAddress(String address) {
        this.address = address;
    }

    public String getRole() {
        return role;
    }

    public void setRole(String role) {
        this.role = role;
    }

    public Timestamp getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(Timestamp createdAt) {
        this.createdAt = createdAt;
    }
}
