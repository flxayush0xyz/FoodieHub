package com.foodiehub.controller;

import com.foodiehub.dao.FoodItemDAO;
import com.foodiehub.dao.OrderDAO;
import com.foodiehub.dao.UserDAO;
import com.foodiehub.model.Order;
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
 * AdminDashboardServlet
 * ---------------------
 * What it does: Loads summary statistics and recent orders for the Admin Dashboard.
 * Why it is needed: Gives the admin a quick overview of the whole restaurant business.
 */
@WebServlet("/admin/dashboard")
public class AdminDashboardServlet extends HttpServlet {

    private final FoodItemDAO foodItemDAO = new FoodItemDAO();
    private final OrderDAO orderDAO = new OrderDAO();
    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Check if logged in AND has ADMIN role
        HttpSession session = request.getSession(false);
        User user = (session == null) ? null : (User) session.getAttribute("user");

        if (user == null || !user.isStaffOrAdmin()) {
            request.getSession(true).setAttribute("errorMessage", "Admin or Staff login required.");
            response.sendRedirect(request.getContextPath() + "/admin");
            return;
        }

        // Gather dashboard statistics
        int totalFoods = foodItemDAO.countFoodItems();
        int totalOrders = orderDAO.countOrders();
        int totalCustomers = userDAO.countCustomers();
        double totalRevenue = orderDAO.getTotalRevenue();
        List<Order> allOrders = orderDAO.getAllOrders();

        request.setAttribute("totalFoods", totalFoods);
        request.setAttribute("totalOrders", totalOrders);
        request.setAttribute("totalCustomers", totalCustomers);
        request.setAttribute("totalRevenue", totalRevenue);
        request.setAttribute("recentOrders", allOrders);

        request.getRequestDispatcher("/admin/dashboard.jsp").forward(request, response);
    }
}
