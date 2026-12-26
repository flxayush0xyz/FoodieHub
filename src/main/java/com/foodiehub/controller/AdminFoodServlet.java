package com.foodiehub.controller;

import com.foodiehub.dao.FoodItemDAO;
import com.foodiehub.model.FoodItem;
import com.foodiehub.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

/**
 * AdminFoodServlet
 * ----------------
 * What it does: Full CRUD controller for admin food management (View, Add, Edit, Delete).
 * Why it is needed: Allows the admin to keep the FoodieHub menu up to date.
 */
@WebServlet("/admin/foods")
public class AdminFoodServlet extends HttpServlet {

    private final FoodItemDAO foodItemDAO = new FoodItemDAO();

    // Simple helper method to block non-admin visitors
    private boolean isAdmin(HttpServletRequest request, HttpServletResponse response) throws IOException {
        HttpSession session = request.getSession(false);
        User user = (session == null) ? null : (User) session.getAttribute("user");

        if (user == null || !user.isStaffOrAdmin()) {
            request.getSession(true).setAttribute("errorMessage", "Admin or Staff login required.");
            response.sendRedirect(request.getContextPath() + "/admin");
            return false;
        }
        return true;
    }

    // GET: Show list of foods, empty Add form, or pre-filled Edit form
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!isAdmin(request, response)) {
            return;
        }

        String action = request.getParameter("action");
        if (action == null) {
            action = "list";
        }

        if ("new".equals(action)) {
            request.getRequestDispatcher("/admin/food-form.jsp").forward(request, response);
            return;
        }

        if ("edit".equals(action)) {
            int id = parseIntSafe(request.getParameter("id"));
            FoodItem foodItem = foodItemDAO.getFoodItemById(id);

            if (foodItem == null) {
                request.getSession().setAttribute("errorMessage", "Food item not found.");
                response.sendRedirect(request.getContextPath() + "/admin/foods");
                return;
            }

            request.setAttribute("foodItem", foodItem);
            request.getRequestDispatcher("/admin/food-form.jsp").forward(request, response);
            return;
        }

        // Default action: show all food items in a table
        List<FoodItem> foodList = foodItemDAO.getAllFoodItems();
        request.setAttribute("foodList", foodList);
        request.getRequestDispatcher("/admin/foods.jsp").forward(request, response);
    }

    // POST: Save a new food item, update an existing item, or delete an item
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!isAdmin(request, response)) {
            return;
        }

        String action = request.getParameter("action");
        HttpSession session = request.getSession();

        // DELETE action
        if ("delete".equals(action)) {
            int id = parseIntSafe(request.getParameter("id"));
            boolean deleted = foodItemDAO.deleteFoodItem(id);

            if (deleted) {
                session.setAttribute("successMessage", "Food item deleted successfully.");
            } else {
                session.setAttribute("errorMessage", "Could not delete the food item.");
            }
            response.sendRedirect(request.getContextPath() + "/admin/foods");
            return;
        }

        // Read form fields for ADD / UPDATE
        String name = request.getParameter("name");
        String description = request.getParameter("description");
        String category = request.getParameter("category");
        String priceText = request.getParameter("price");
        String imageUrl = request.getParameter("imageUrl");
        boolean available = "on".equals(request.getParameter("available"))
                         || "true".equals(request.getParameter("available"));

        name = (name == null) ? "" : name.trim();
        description = (description == null) ? "" : description.trim();
        category = (category == null) ? "" : category.trim();
        imageUrl = (imageUrl == null) ? "" : imageUrl.trim();

        if (imageUrl.isEmpty()) {
            imageUrl = "images/default-food.svg";
        }

        double price = 0.0;
        try {
            price = Double.parseDouble(priceText);
        } catch (Exception e) {
            price = -1;
        }

        // Basic validation
        if (name.isEmpty() || description.isEmpty() || category.isEmpty() || price <= 0) {
            session.setAttribute("errorMessage", "Please enter valid name, description, category, and positive price.");
            response.sendRedirect(request.getContextPath() + "/admin/foods");
            return;
        }

        FoodItem item = new FoodItem();
        item.setName(name);
        item.setDescription(description);
        item.setCategory(category);
        item.setPrice(price);
        item.setImageUrl(imageUrl);
        item.setAvailable(available);

        if ("update".equals(action)) {
            item.setId(parseIntSafe(request.getParameter("id")));
            boolean updated = foodItemDAO.updateFoodItem(item);
            if (updated) {
                session.setAttribute("successMessage", "Food item updated successfully!");
            } else {
                session.setAttribute("errorMessage", "Failed to update food item.");
            }
        } else {
            boolean added = foodItemDAO.addFoodItem(item);
            if (added) {
                session.setAttribute("successMessage", "New food item added to the menu!");
            } else {
                session.setAttribute("errorMessage", "Failed to add food item.");
            }
        }

        response.sendRedirect(request.getContextPath() + "/admin/foods");
    }

    private int parseIntSafe(String value) {
        try {
            return Integer.parseInt(value);
        } catch (NumberFormatException e) {
            return 0;
        }
    }
}
