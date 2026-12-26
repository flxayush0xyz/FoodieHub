package com.foodiehub.controller;

import com.foodiehub.dao.OrderDAO;
import com.foodiehub.model.CartItem;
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
 * OrderServlet
 * ------------
 * What it does: Places a new order from the cart and shows the customer's order history.
 * Why it is needed: Connects cart.jsp checkout form and orders.jsp history page with OrderDAO.
 */
@WebServlet("/orders")
public class OrderServlet extends HttpServlet {

    private final OrderDAO orderDAO = new OrderDAO();

    // GET: Show the logged-in customer's order history
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        User user = (session == null) ? null : (User) session.getAttribute("user");

        // Must be logged in to see personal orders
        if (user == null) {
            request.getSession(true).setAttribute("errorMessage", "Please login to view your orders.");
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        List<Order> orderList = orderDAO.getOrdersByUserId(user.getId());
        request.setAttribute("orderList", orderList);
        request.getRequestDispatcher("/orders.jsp").forward(request, response);
    }

    // POST: Place a new order using items currently inside the cart
    @Override
    @SuppressWarnings("unchecked")
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        User user = (session == null) ? null : (User) session.getAttribute("user");

        // Must be logged in to place an order
        if (user == null) {
            request.getSession(true).setAttribute("errorMessage", "Please login before placing your order.");
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        List<CartItem> cart = (List<CartItem>) session.getAttribute("cart");
        if (cart == null || cart.isEmpty()) {
            session.setAttribute("errorMessage", "Your cart is empty. Add food items before ordering.");
            response.sendRedirect(request.getContextPath() + "/home");
            return;
        }

        String deliveryAddress = request.getParameter("deliveryAddress");
        String phone = request.getParameter("phone");
        String paymentMethod = request.getParameter("paymentMethod");

        if (deliveryAddress == null || deliveryAddress.trim().isEmpty()
                || phone == null || phone.trim().isEmpty()) {
            session.setAttribute("errorMessage", "Please enter your delivery address and phone number.");
            response.sendRedirect(request.getContextPath() + "/cart");
            return;
        }

        if (paymentMethod == null || paymentMethod.trim().isEmpty()) {
            paymentMethod = "Cash on Delivery";
        }

        // Calculate total amount from cart items on the server side
        double totalAmount = 0.0;
        for (CartItem item : cart) {
            totalAmount += item.getSubtotal();
        }

        Order order = new Order();
        order.setUserId(user.getId());
        order.setTotalAmount(totalAmount);
        order.setDeliveryAddress(deliveryAddress.trim());
        order.setPhone(phone.trim());
        order.setPaymentMethod(paymentMethod.trim());

        int newOrderId = orderDAO.placeOrder(order, cart);
        if (newOrderId > 0) {
            // Clear cart after successful order
            cart.clear();
            session.setAttribute("successMessage",
                    "Order #" + newOrderId + " placed successfully! Thank you for ordering with FoodieHub.");
            response.sendRedirect(request.getContextPath() + "/orders");
        } else {
            session.setAttribute("errorMessage", "Could not place your order. Please try again.");
            response.sendRedirect(request.getContextPath() + "/cart");
        }
    }
}
