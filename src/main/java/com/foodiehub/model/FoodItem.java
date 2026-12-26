package com.foodiehub.model;

import java.sql.Timestamp;

/**
 * FoodItem model class
 * --------------------
 * What it does: Stores details for one food item on the FoodieHub menu.
 * Why it is needed: Used whenever we show menu items, add them to cart,
 *                   or manage them from the admin panel.
 */
public class FoodItem {

    private int id;
    private String name;
    private String description;
    private String category;
    private double price;
    private String imageUrl;
    private boolean available;
    private Timestamp createdAt;

    public FoodItem() {
    }

    public FoodItem(int id, String name, String description, String category,
                    double price, String imageUrl, boolean available) {
        this.id = id;
        this.name = name;
        this.description = description;
        this.category = category;
        this.price = price;
        this.imageUrl = imageUrl;
        this.available = available;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getCategory() {
        return category;
    }

    public void setCategory(String category) {
        this.category = category;
    }

    public double getPrice() {
        return price;
    }

    public void setPrice(double price) {
        this.price = price;
    }

    public String getImageUrl() {
        return imageUrl;
    }

    public void setImageUrl(String imageUrl) {
        this.imageUrl = imageUrl;
    }

    public boolean isAvailable() {
        return available;
    }

    public void setAvailable(boolean available) {
        this.available = available;
    }

    public Timestamp getCreatedAt() {
        return createdAt;
    }

    public void setCreatedAt(Timestamp createdAt) {
        this.createdAt = createdAt;
    }
}
