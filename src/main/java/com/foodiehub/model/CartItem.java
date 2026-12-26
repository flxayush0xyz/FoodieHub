package com.foodiehub.model;

/**
 * CartItem model class
 * --------------------
 * What it does: Stores one food item and its selected quantity inside the shopping cart.
 * Why it is needed: Kept in the user's HttpSession while they browse and shop.
 */
public class CartItem {

    private FoodItem foodItem;
    private int quantity;

    public CartItem() {
    }

    public CartItem(FoodItem foodItem, int quantity) {
        this.foodItem = foodItem;
        this.quantity = quantity;
    }

    // Calculates total price for this cart row (price * quantity)
    public double getSubtotal() {
        return foodItem.getPrice() * quantity;
    }

    public FoodItem getFoodItem() {
        return foodItem;
    }

    public void setFoodItem(FoodItem foodItem) {
        this.foodItem = foodItem;
    }

    public int getQuantity() {
        return quantity;
    }

    public void setQuantity(int quantity) {
        this.quantity = quantity;
    }
}
