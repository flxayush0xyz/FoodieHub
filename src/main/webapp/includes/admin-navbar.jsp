<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.foodiehub.model.User" %>
<%@ page import="com.foodiehub.util.HtmlUtil" %>
<%
    User currentUser = (User) session.getAttribute("user");

    String successMessage = (String) session.getAttribute("successMessage");
    String errorMessage = (String) session.getAttribute("errorMessage");
    if (successMessage != null) session.removeAttribute("successMessage");
    if (errorMessage != null) session.removeAttribute("errorMessage");

    String ctx = request.getContextPath();
%>
<header class="navbar admin-navbar" style="background: #1c1917; border-bottom: 1px solid #292524;">
    <div class="container nav-inner">
        <a class="brand" href="<%= ctx %>/admin/dashboard" style="color: #ffffff;">
            <span class="brand-icon">&#9881;&#65039;</span>
            Foodie<span>Hub</span>
            <span class="role-badge role-admin" style="margin-left: 0.35rem;">ADMIN &amp; STAFF</span>
        </a>

        <nav class="nav-links">
            <a class="nav-link" style="color: #f5f5f4;" href="<%= ctx %>/admin/dashboard">Dashboard</a>
            <a class="nav-link" style="color: #f5f5f4;" href="<%= ctx %>/admin/foods">Food Items</a>
            <a class="nav-link" style="color: #f5f5f4;" href="<%= ctx %>/admin/foods?action=new">+ Add Food</a>
            <a class="nav-link" style="color: #f5f5f4;" href="<%= ctx %>/admin/orders">Orders</a>

            <% if (currentUser != null) { %>
                <span class="nav-user" style="color: #d6d3d1;">
                    <%= HtmlUtil.escape(currentUser.getFullName()) %>
                </span>
                <a class="btn btn-primary btn-sm" href="<%= ctx %>/logout">Logout</a>
            <% } %>
        </nav>
    </div>
</header>

<div class="container">
    <% if (successMessage != null) { %>
        <div class="alert alert-success">
            <span><%= HtmlUtil.escape(successMessage) %></span>
            <button type="button" class="alert-close" onclick="closeAlert(this)">&times;</button>
        </div>
    <% } %>

    <% if (errorMessage != null) { %>
        <div class="alert alert-error">
            <span><%= HtmlUtil.escape(errorMessage) %></span>
            <button type="button" class="alert-close" onclick="closeAlert(this)">&times;</button>
        </div>
    <% } %>
</div>
