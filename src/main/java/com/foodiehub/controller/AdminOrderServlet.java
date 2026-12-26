package com.foodiehub.controller;

import com.foodiehub.dao.OrderDAO;
import com.foodiehub.model.Order;
import com.foodiehub.model.User;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.Arrays;
import java.util.List;

/**
 * AdminOrderServlet
 * -----------------
 * What it does: Shows all customer orders to the admin and updates their status.
 * Why it is needed: Lets the restaurant track orders from Pending -> Preparing -> Delivered.
 */
@WebServlet("/admin/orders")
public class AdminOrderServlet extends HttpServlet {

    private final OrderDAO orderDAO = new OrderDAO();

    // Only these status names are allowed
    private static final List<String> ALLOWED_STATUSES = Arrays.asList(
            "Pending", "Preparing", "Out for Delivery", "Delivered", "Cancelled"
    );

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

    // GET: View all customer orders
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!isAdmin(request, response)) {
            return;
        }

        List<Order> orderList = orderDAO.getAllOrders();
        request.setAttribute("orderList", orderList);
        request.getRequestDispatcher("/admin/orders.jsp").forward(request, response);
    }

    // POST: Update status of one order
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!isAdmin(request, response)) {
            return;
        }

        int orderId = 0;
        try {
            orderId = Integer.parseInt(request.getParameter("orderId"));
        } catch (NumberFormatException e) {
            orderId = 0;
        }

        String status = request.getParameter("status");
        HttpSession session = request.getSession();

        if (orderId > 0 && status != null && ALLOWED_STATUSES.contains(status)) {
            boolean updated = orderDAO.updateOrderStatus(orderId, status);
            if (updated) {
                session.setAttribute("successMessage", "Order #" + orderId + " status updated to " + status + ".");
            } else {
                session.setAttribute("errorMessage", "Could not update order status.");
            }
        } else {
            session.setAttribute("errorMessage", "Invalid order ID or status.");
        }

        response.sendRedirect(request.getContextPath() + "/admin/orders");
    }
}
