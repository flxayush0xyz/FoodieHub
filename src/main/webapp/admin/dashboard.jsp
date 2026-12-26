<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.foodiehub.model.Order" %>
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
    Integer totalFoods = (Integer) request.getAttribute("totalFoods");
    Integer totalOrders = (Integer) request.getAttribute("totalOrders");
    Integer totalCustomers = (Integer) request.getAttribute("totalCustomers");
    Double totalRevenue = (Double) request.getAttribute("totalRevenue");
    List<Order> recentOrders = (List<Order>) request.getAttribute("recentOrders");
    String ctx = request.getContextPath();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - FoodieHub</title>
    <link rel="stylesheet" href="<%= ctx %>/css/style.css">
</head>
<body>

<jsp:include page="/includes/admin-navbar.jsp" />

<main class="container section">
    <div class="section-header">
        <div>
            <h2 class="section-title">Admin Dashboard</h2>
            <p class="section-subtitle">Overview of menu items, customer orders, and restaurant revenue.</p>
        </div>
        <div class="inline-actions">
            <a href="<%= ctx %>/admin/foods?action=new" class="btn btn-primary btn-sm">+ Add New Food</a>
            <a href="<%= ctx %>/admin/orders" class="btn btn-outline btn-sm">Manage Orders</a>
        </div>
    </div>

    <div class="admin-nav">
        <a href="<%= ctx %>/admin/dashboard" class="pill active">Dashboard Overview</a>
        <a href="<%= ctx %>/admin/foods" class="pill">Food Items CRUD</a>
        <a href="<%= ctx %>/admin/orders" class="pill">Customer Orders</a>
    </div>

    <!-- KPI Stat Cards -->
    <div class="stats-grid">
        <div class="stat-card accent">
            <div class="stat-label">Total Revenue</div>
            <div class="stat-value">&#8377;<%= String.format("%.2f", totalRevenue != null ? totalRevenue : 0.0) %></div>
        </div>
        <div class="stat-card">
            <div class="stat-label">Total Orders</div>
            <div class="stat-value"><%= totalOrders != null ? totalOrders : 0 %></div>
        </div>
        <div class="stat-card">
            <div class="stat-label">Menu Items</div>
            <div class="stat-value"><%= totalFoods != null ? totalFoods : 0 %></div>
        </div>
        <div class="stat-card">
            <div class="stat-label">Customers</div>
            <div class="stat-value"><%= totalCustomers != null ? totalCustomers : 0 %></div>
        </div>
    </div>

    <!-- Recent Orders Table -->
    <div class="card">
        <div class="section-header" style="margin-bottom: 0.9rem;">
            <h3>Recent Customer Orders</h3>
            <a href="<%= ctx %>/admin/orders" class="btn btn-secondary btn-sm">View All Orders</a>
        </div>

        <% if (recentOrders == null || recentOrders.isEmpty()) { %>
            <p style="color: var(--muted);">No customer orders have been placed yet.</p>
        <% } else { %>
            <div class="table-wrap">
                <table>
                    <thead>
                        <tr>
                            <th>Order ID</th>
                            <th>Customer</th>
                            <th>Date</th>
                            <th>Payment</th>
                            <th>Total</th>
                            <th>Status</th>
                        </tr>
                    </thead>
                    <tbody>
                        <%
                            int limit = Math.min(recentOrders.size(), 6);
                            for (int i = 0; i < limit; i++) {
                                Order order = recentOrders.get(i);
                        %>
                            <tr>
                                <td><strong>#<%= order.getId() %></strong></td>
                                <td><%= HtmlUtil.escape(order.getCustomerName()) %></td>
                                <td><%= order.getOrderDate() %></td>
                                <td><%= HtmlUtil.escape(order.getPaymentMethod()) %></td>
                                <td><strong>&#8377;<%= String.format("%.2f", order.getTotalAmount()) %></strong></td>
                                <td>
                                    <span class="badge <%= getStatusClass(order.getStatus()) %>">
                                        <%= HtmlUtil.escape(order.getStatus()) %>
                                    </span>
                                </td>
                            </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        <% } %>
    </div>
</main>

<jsp:include page="/includes/footer.jsp" />
</body>
</html>
