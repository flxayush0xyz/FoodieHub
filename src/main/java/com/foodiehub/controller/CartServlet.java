package com.foodiehub.controller;

import com.foodiehub.dao.FoodItemDAO;
import com.foodiehub.model.CartItem;
import com.foodiehub.model.FoodItem;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

/**
 * CartServlet
 * -----------
 * What it does: Manages the customer's shopping cart stored in HttpSession.
 * Why it is needed: Supports adding items, changing quantity, removing an item, and clearing cart.
 */
@WebServlet("/cart")
public class CartServlet extends HttpServlet {

    private final FoodItemDAO foodItemDAO = new FoodItemDAO();

    // Helper method: reads the cart list from session (or creates a new empty list)
    @SuppressWarnings("unchecked")
    private List<CartItem> getCart(HttpSession session) {
        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
        if (cart == null) {
            cart = new ArrayList<>();
            session.setAttribute("cart", cart);
        }
        return cart;
    }

    // GET: Open the shopping cart page
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<CartItem> cart = getCart(request.getSession(true));
        request.setAttribute("cart", cart);
        request.getRequestDispatcher("/cart.jsp").forward(request, response);
    }

    // POST: Perform add / update / remove / clear actions on the cart
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(true);
        List<CartItem> cart = getCart(session);

        String action = request.getParameter("action");
        if (action == null) {
            action = "";
        }

        if ("add".equals(action)) {
            int foodId = parseIntSafe(request.getParameter("foodId"));
            int quantity = parseIntSafe(request.getParameter("quantity"));
            if (quantity < 1) {
                quantity = 1;
            }

            FoodItem food = foodItemDAO.getFoodItemById(foodId);
            if (food != null && food.isAvailable()) {
                boolean alreadyInCart = false;

                // If item is already in cart, just increase its quantity
                for (CartItem item : cart) {
                    if (item.getFoodItem().getId() == foodId) {
                        item.setQuantity(item.getQuantity() + quantity);
                        alreadyInCart = true;
                        break;
                    }
                }

                // Otherwise add it as a new row in the cart
                if (!alreadyInCart) {
                    cart.add(new CartItem(food, quantity));
                }
                session.setAttribute("successMessage", food.getName() + " added to your cart!");
            } else {
                session.setAttribute("errorMessage", "Sorry, that food item is not available.");
            }

            // Send user back to the page they clicked "Add to Cart" from
            String redirectTo = request.getParameter("redirectTo");
            if ("cart".equals(redirectTo)) {
                response.sendRedirect(request.getContextPath() + "/cart");
            } else {
                response.sendRedirect(request.getContextPath() + "/home");
            }
            return;
        }

        if ("update".equals(action)) {
            int foodId = parseIntSafe(request.getParameter("foodId"));
            int quantity = parseIntSafe(request.getParameter("quantity"));

            for (int i = 0; i < cart.size(); i++) {
                CartItem item = cart.get(i);
                if (item.getFoodItem().getId() == foodId) {
                    if (quantity <= 0) {
                        cart.remove(i);
                    } else {
                        item.setQuantity(quantity);
                    }
                    break;
                }
            }
            session.setAttribute("successMessage", "Cart updated.");
        } else if ("remove".equals(action)) {
            int foodId = parseIntSafe(request.getParameter("foodId"));
            cart.removeIf(item -> item.getFoodItem().getId() == foodId);
            session.setAttribute("successMessage", "Item removed from cart.");
        } else if ("clear".equals(action)) {
            cart.clear();
            session.setAttribute("successMessage", "Your cart has been cleared.");
        }

        response.sendRedirect(request.getContextPath() + "/cart");
    }

    // Helper method: safely converts a String to int without crashing
    private int parseIntSafe(String value) {
        try {
            return Integer.parseInt(value);
        } catch (NumberFormatException e) {
            return 0;
        }
    }
}
