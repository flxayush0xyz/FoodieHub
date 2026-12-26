<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.foodiehub.model.Order" %>
<%@ page import="com.foodiehub.model.OrderItem" %>
<%@ page import="com.foodiehub.util.HtmlUtil" %>
<%!
    private String getStatusClass(String status) {
        if ("Preparing".equals(status)) return "status-preparing";
        if ("Out for Delivery".equals(status)) return "status-out";
        if ("Delivered".equals(status)) return "status-delivered";
        if ("Cancelled".equals(status)) return "status-cancelled";
        return "status-pending";
    }
%>
<%
    List<Order> orderList = (List<Order>) request.getAttribute("orderList");
    String[] statusOptions = {"Pending", "Preparing", "Out for Delivery", "Delivered", "Cancelled"};
    String ctx = request.getContextPath();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Orders - Admin - FoodieHub</title>
    <link rel="stylesheet" href="<%= ctx %>/css/style.css">
</head>
<body>

<jsp:include page="/includes/admin-navbar.jsp" />

<main class="container section">
    <div class="section-header">
        <div>
            <h2 class="section-title">Manage Customer Orders</h2>
            <p class="section-subtitle">View ordered items and update delivery status for every order.</p>
        </div>
    </div>

    <div class="admin-nav">
        <a href="<%= ctx %>/admin/dashboard" class="pill">Dashboard Overview</a>
        <a href="<%= ctx %>/admin/foods" class="pill">Food Items CRUD</a>
        <a href="<%= ctx %>/admin/orders" class="pill active">Customer Orders</a>
    </div>

    <% if (orderList == null || orderList.isEmpty()) { %>
        <div class="empty-state">
            <div class="emoji">&#128230;</div>
            <h3>No orders found</h3>
            <p>Customer orders will show up here as soon as someone checks out.</p>
        </div>
    <% } else { %>
        <% for (Order order : orderList) { %>
            <div class="order-card">
                <div class="order-header">
                    <div>
                        <strong>Order #<%= order.getId() %></strong>
                        &mdash; <%= HtmlUtil.escape(order.getCustomerName()) %>
                        <span style="color: var(--muted); font-size: 0.88rem;">
                            (<%= HtmlUtil.escape(order.getCustomerEmail()) %>)
                        </span>
                        <div class="order-meta">
                            Date: <%= order.getOrderDate() %> &bull;
                            Payment: <%= HtmlUtil.escape(order.getPaymentMethod()) %> &bull;
                            Phone: <%= HtmlUtil.escape(order.getPhone()) %>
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
                        <strong>Deliver To:</strong> <%= HtmlUtil.escape(order.getDeliveryAddress()) %><br>
                        <strong>Total Amount:</strong> &#8377;<%= String.format("%.2f", order.getTotalAmount()) %>
                    </span>

                    <form class="inline-actions" action="<%= ctx %>/admin/orders" method="post">
                        <input type="hidden" name="orderId" value="<%= order.getId() %>">
                        <select name="status" class="form-control" style="width: auto; padding: 0.42rem 0.7rem;">
                            <% for (String opt : statusOptions) { %>
                                <option value="<%= opt %>" <%= opt.equals(order.getStatus()) ? "selected" : "" %>>
                                    <%= opt %>
                                </option>
                            <% } %>
                        </select>
                        <button type="submit" class="btn btn-primary btn-sm">Update Status</button>
                    </form>
                </div>
            </div>
        <% } %>
    <% } %>
</main>

<jsp:include page="/includes/footer.jsp" />
</body>
</html>
