<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.foodiehub.util.HtmlUtil" %>
<%
    String error = (String) request.getAttribute("error");
    String errorMessage = (String) session.getAttribute("errorMessage");
    String successMessage = (String) session.getAttribute("successMessage");
    if (errorMessage != null) session.removeAttribute("errorMessage");
    if (successMessage != null) session.removeAttribute("successMessage");

    String ctx = request.getContextPath();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin &amp; Staff Portal - FoodieHub</title>
    <link rel="stylesheet" href="<%= ctx %>/css/style.css">
</head>
<body style="background: #1c1917; color: #f5f5f4;">

<main class="container">
    <div class="auth-wrapper" style="margin-top: 4rem;">
        <div class="auth-card" style="color: #1f2937;">
            <div style="display: flex; align-items: center; gap: 0.65rem; margin-bottom: 0.6rem;">
                <span class="brand-icon">&#9881;&#65039;</span>
                <div>
                    <h2 style="margin: 0; font-size: 1.45rem;">Admin &amp; Staff Portal</h2>
                    <span class="role-badge role-admin">AUTHORIZED STAFF ONLY</span>
                </div>
            </div>
            <p class="subtitle">Sign in to manage menu items, view customer orders, and update delivery status.</p>

            <% if (successMessage != null) { %>
                <div class="alert alert-success" style="margin: 0 0 1rem;">
                    <span><%= HtmlUtil.escape(successMessage) %></span>
                </div>
            <% } %>

            <% if (error != null) { %>
                <div class="alert alert-error" style="margin: 0 0 1rem;">
                    <span><%= HtmlUtil.escape(error) %></span>
                </div>
            <% } else if (errorMessage != null) { %>
                <div class="alert alert-error" style="margin: 0 0 1rem;">
                    <span><%= HtmlUtil.escape(errorMessage) %></span>
                </div>
            <% } %>

            <form action="<%= ctx %>/admin" method="post">
                <div class="form-group">
                    <label for="email">Staff / Admin Email</label>
                    <input type="email" id="email" name="email" class="form-control"
                           placeholder="admin@foodiehub.com" required>
                </div>

                <div class="form-group">
                    <label for="password">Password</label>
                    <input type="password" id="password" name="password" class="form-control"
                           placeholder="Enter staff password" required>
                </div>

                <button type="submit" class="btn btn-primary btn-block" style="margin-top: 0.6rem;">
                    Sign In to Admin &amp; Staff Portal
                </button>
            </form>

            <div class="demo-box">
                <strong>Quick Demo Login (Admin):</strong>
                <form action="<%= ctx %>/admin" method="post" style="margin-top: 0.45rem;">
                    <input type="hidden" name="email" value="admin@foodiehub.com">
                    <input type="hidden" name="password" value="admin123">
                    <button type="submit" class="btn btn-primary btn-sm btn-block">
                        &#9881;&#65039; Login as Admin (Demo)
                    </button>
                </form>
                <div style="margin-top: 0.45rem; font-size: 0.8rem;">
                    admin@foodiehub.com / admin123
                </div>
            </div>

            <p class="auth-switch">
                Looking to order food? <a href="<%= ctx %>/home">Go to Customer Website &rarr;</a>
            </p>
        </div>
    </div>
</main>

</body>
</html>
