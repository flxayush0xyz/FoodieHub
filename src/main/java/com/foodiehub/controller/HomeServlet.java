package com.foodiehub.controller;

import com.foodiehub.dao.FoodItemDAO;
import com.foodiehub.model.FoodItem;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

/**
 * HomeServlet
 * -----------
 * What it does: Loads menu items and food categories from MySQL and opens menu.jsp.
 * Why it is needed: Keeps database logic out of menu.jsp (MVC Controller role).
 */
@WebServlet("/home")
public class HomeServlet extends HttpServlet {

    private final FoodItemDAO foodItemDAO = new FoodItemDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Read optional category filter and search text from the URL query string
        String selectedCategory = request.getParameter("category");
        String searchText = request.getParameter("search");

        if (selectedCategory == null || selectedCategory.trim().isEmpty()) {
            selectedCategory = "All";
        }
        if (searchText == null) {
            searchText = "";
        }

        // Fetch data from database using FoodItemDAO
        List<FoodItem> foodList = foodItemDAO.getAvailableFoodItems(selectedCategory, searchText);
        List<String> categories = foodItemDAO.getAllCategories();

        // Send data to menu.jsp using request attributes
        request.setAttribute("foodList", foodList);
        request.setAttribute("categories", categories);
        request.setAttribute("selectedCategory", selectedCategory);
        request.setAttribute("searchText", searchText);

        request.getRequestDispatcher("/menu.jsp").forward(request, response);
    }
}
