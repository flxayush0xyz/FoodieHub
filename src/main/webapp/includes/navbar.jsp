<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.foodiehub.model.User" %>
<%@ page import="com.foodiehub.model.CartItem" %>
<%@ page import="com.foodiehub.util.HtmlUtil" %>
<%
    User currentUser = (User) session.getAttribute("user");

    // Count total items currently in the shopping cart
    int cartCount = 0;
    List<CartItem> navCart = (List<CartItem>) session.getAttribute("cart");
    if (navCart != null) {
        for (CartItem ci : navCart) {
            cartCount += ci.getQuantity();
        }
    }

    // Read one-time flash messages and remove them so they show only once
    String successMessage = (String) session.getAttribute("successMessage");
    String errorMessage = (String) session.getAttribute("errorMessage");
    if (successMessage != null) {
        session.removeAttribute("successMessage");
    }
    if (errorMessage != null) {
        session.removeAttribute("errorMessage");
    }

    String ctx = request.getContextPath();
%>
<header class="navbar">
    <div class="container nav-inner">
        <a class="brand" href="<%= ctx %>/home">
            <span class="brand-icon">&#127828;</span>
            Foodie<span>Hub</span>
        </a>

        <nav class="nav-links">
            <a class="nav-link" href="<%= ctx %>/home">Menu</a>
            <a class="nav-link" href="<%= ctx %>/orders">My Orders</a>

            <a class="cart-link" href="<%= ctx %>/cart">
                &#128722; Cart <span class="cart-badge"><%= cartCount %></span>
            </a>

            <% if (currentUser == null) { %>
                <a class="nav-link" href="<%= ctx %>/login">Login</a>
                <a class="btn btn-primary btn-sm" href="<%= ctx %>/register">Sign Up</a>
            <% } else { %>
                <span class="nav-user">
                    Hi, <%= HtmlUtil.escape(currentUser.getFullName()) %>
                </span>
                <a class="btn btn-outline btn-sm" href="<%= ctx %>/logout">Logout</a>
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
