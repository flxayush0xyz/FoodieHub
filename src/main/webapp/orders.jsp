<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.foodiehub.model.Order" %>
<%@ page import="com.foodiehub.model.OrderItem" %>
<%@ page import="com.foodiehub.util.HtmlUtil" %>
<%!
    // Helper method: returns CSS class name for each order status badge
    private String getStatusClass(String status) {
        if ("Preparing".equals(status)) return "status-preparing";
        if ("Out for Delivery".equals(status)) return "status-out";
        if ("Delivered".equals(status)) return "status-delivered";
        if ("Cancelled".equals(status)) return "status-cancelled";
        return "status-pending";
    }

    // Helper method: returns step number (1 to 4) for the progress bar
    private int getStepNumber(String status) {
        if ("Pending".equals(status)) return 1;
        if ("Preparing".equals(status)) return 2;
        if ("Out for Delivery".equals(status)) return 3;
        if ("Delivered".equals(status)) return 4;
        return 0; // Cancelled
    }
%>
<%
    List<Order> orderList = (List<Order>) request.getAttribute("orderList");
    String ctx = request.getContextPath();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>My Orders - FoodieHub</title>
    <link rel="stylesheet" href="<%= ctx %>/css/style.css">
</head>
<body>

<jsp:include page="/includes/navbar.jsp" />

<main class="container section">
    <div class="section-header">
        <div>
            <h2 class="section-title">My Order History</h2>
            <p class="section-subtitle">Track all your past and active FoodieHub orders.</p>
        </div>
        <a href="<%= ctx %>/home" class="btn btn-primary btn-sm">Order More Food</a>
    </div>

    <% if (orderList == null || orderList.isEmpty()) { %>
        <div class="empty-state">
            <div class="emoji">&#128230;</div>
            <h3>No orders yet</h3>
            <p>When you place an order, it will appear here with live status updates.</p>
            <a href="<%= ctx %>/home" class="btn btn-primary">Explore Menu</a>
        </div>
    <% } else { %>
        <% for (Order order : orderList) {
            int step = getStepNumber(order.getStatus());
        %>
            <div class="order-card">
                <div class="order-header">
                    <div>
                        <strong>Order #<%= order.getId() %></strong>
                        <div class="order-meta">
                            Placed on: <%= order.getOrderDate() %> &bull;
                            Payment: <%= HtmlUtil.escape(order.getPaymentMethod()) %>
                        </div>
                    </div>
                    <span class="badge <%= getStatusClass(order.getStatus()) %>">
                        <%= HtmlUtil.escape(order.getStatus()) %>
                    </span>
                </div>

                <ul class="order-items-list">
                    <% for (OrderItem item : order.getItems()) { %>
                        <li>
                            <span><%= HtmlUtil.escape(item.getFoodName()) %> &times; <%= item.getQuantity() %></span>
                            <span>&#8377;<%= String.format("%.2f", item.getSubtotal()) %></span>
                        </li>
                    <% } %>
                </ul>

                <div class="order-footer">
                    <span>
                        <strong>Delivery Address:</strong> <%= HtmlUtil.escape(order.getDeliveryAddress()) %>
                        &bull; <strong>Phone:</strong> <%= HtmlUtil.escape(order.getPhone()) %>
                    </span>
                    <strong style="font-size: 1.05rem;">
                        Total: &#8377;<%= String.format("%.2f", order.getTotalAmount()) %>
                    </strong>
                </div>

                <% if (step > 0) { %>
                    <div class="progress-steps">
                        <div class="progress-step <%= step > 1 ? "done" : (step == 1 ? "active" : "") %>">
                            1. Pending
                        </div>
                        <div class="progress-step <%= step > 2 ? "done" : (step == 2 ? "active" : "") %>">
                            2. Preparing
                        </div>
                        <div class="progress-step <%= step > 3 ? "done" : (step == 3 ? "active" : "") %>">
                            3. Out for Delivery
                        </div>
                        <div class="progress-step <%= step == 4 ? "done" : "" %>">
                            4. Delivered
                        </div>
                    </div>
                <% } %>
            </div>
        <% } %>
    <% } %>
</main>

<jsp:include page="/includes/footer.jsp" />
</body>
</html>
