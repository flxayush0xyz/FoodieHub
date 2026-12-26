<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.foodiehub.model.FoodItem" %>
<%@ page import="com.foodiehub.util.HtmlUtil" %>
<%
    List<FoodItem> foodList = (List<FoodItem>) request.getAttribute("foodList");
    String ctx = request.getContextPath();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Foods - Admin - FoodieHub</title>
    <link rel="stylesheet" href="<%= ctx %>/css/style.css">
</head>
<body>

<jsp:include page="/includes/admin-navbar.jsp" />

<main class="container section">
    <div class="section-header">
        <div>
            <h2 class="section-title">Manage Food Items</h2>
            <p class="section-subtitle">Add, update, or remove dishes from the FoodieHub menu.</p>
        </div>
        <a href="<%= ctx %>/admin/foods?action=new" class="btn btn-primary">+ Add New Food</a>
    </div>

    <div class="admin-nav">
        <a href="<%= ctx %>/admin/dashboard" class="pill">Dashboard Overview</a>
        <a href="<%= ctx %>/admin/foods" class="pill active">Food Items CRUD</a>
        <a href="<%= ctx %>/admin/orders" class="pill">Customer Orders</a>
    </div>

    <div class="card">
        <% if (foodList == null || foodList.isEmpty()) { %>
            <div class="empty-state">
                <div class="emoji">&#127858;</div>
                <h3>No food items in database</h3>
                <p>Click "Add New Food" to create your first menu item.</p>
                <a href="<%= ctx %>/admin/foods?action=new" class="btn btn-primary">Add Food Item</a>
            </div>
        <% } else { %>
            <div class="table-wrap">
                <table>
                    <thead>
                        <tr>
                            <th>Image</th>
                            <th>Name &amp; Description</th>
                            <th>Category</th>
                            <th>Price</th>
                            <th>Status</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (FoodItem food : foodList) { %>
                            <tr>
                                <td>
                                    <img class="table-thumb"
                                         src="<%= HtmlUtil.safeImageUrl(ctx, food.getImageUrl()) %>"
                                         alt="<%= HtmlUtil.escape(food.getName()) %>"
                                         onerror="this.src='<%= ctx %>/images/default-food.svg'">
                                </td>
                                <td>
                                    <strong><%= HtmlUtil.escape(food.getName()) %></strong>
                                    <div style="font-size: 0.82rem; color: var(--muted); max-width: 280px;">
                                        <%= HtmlUtil.escape(food.getDescription()) %>
                                    </div>
                                </td>
                                <td><%= HtmlUtil.escape(food.getCategory()) %></td>
                                <td><strong>&#8377;<%= String.format("%.2f", food.getPrice()) %></strong></td>
                                <td>
                                    <% if (food.isAvailable()) { %>
                                        <span class="badge status-delivered">Available</span>
                                    <% } else { %>
                                        <span class="badge status-cancelled">Unavailable</span>
                                    <% } %>
                                </td>
                                <td>
                                    <div class="inline-actions">
                                        <a href="<%= ctx %>/admin/foods?action=edit&id=<%= food.getId() %>"
                                           class="btn btn-secondary btn-sm">Edit</a>

                                        <form action="<%= ctx %>/admin/foods" method="post"
                                              data-name="<%= HtmlUtil.escape(food.getName()) %>"
                                              onsubmit="return confirmDelete(this.dataset.name)">
                                            <input type="hidden" name="action" value="delete">
                                            <input type="hidden" name="id" value="<%= food.getId() %>">
                                            <button type="submit" class="btn btn-danger btn-sm">Delete</button>
                                        </form>
                                    </div>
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
