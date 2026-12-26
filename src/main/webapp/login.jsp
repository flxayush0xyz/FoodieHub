<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.foodiehub.util.HtmlUtil" %>
<%
    String error = (String) request.getAttribute("error");
    String ctx = request.getContextPath();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - FoodieHub</title>
    <link rel="stylesheet" href="<%= ctx %>/css/style.css">
</head>
<body>

<jsp:include page="/includes/navbar.jsp" />

<main class="container">
    <div class="auth-wrapper">
        <div class="auth-card">
            <h2>Welcome back!</h2>
            <p class="subtitle">Login to order food or manage your FoodieHub dashboard.</p>

            <% if (error != null) { %>
                <div class="alert alert-error" style="margin: 0 0 1rem;">
                    <span><%= HtmlUtil.escape(error) %></span>
                </div>
            <% } %>

            <form action="<%= ctx %>/login" method="post">
                <div class="form-group">
                    <label for="email">Email Address</label>
                    <input type="email" id="email" name="email" class="form-control"
                           placeholder="you@example.com" required>
                </div>

                <div class="form-group">
                    <label for="password">Password</label>
                    <input type="password" id="password" name="password" class="form-control"
                           placeholder="Enter your password" required>
                </div>

                <button type="submit" class="btn btn-primary btn-block" style="margin-top: 0.6rem;">
                    Login to FoodieHub
                </button>
            </form>

            <div class="demo-box">
                <strong>Quick Demo Login (Customer):</strong>
                <form action="<%= ctx %>/login" method="post" style="margin-top: 0.45rem;">
                    <input type="hidden" name="email" value="customer@foodiehub.com">
                    <input type="hidden" name="password" value="customer123">
                    <button type="submit" class="btn btn-primary btn-sm btn-block">
                        &#128100; Login as Customer (Demo)
                    </button>
                </form>
                <div style="margin-top: 0.45rem; font-size: 0.8rem;">
                    customer@foodiehub.com / customer123
                </div>
            </div>

            <p class="auth-switch">
                New to FoodieHub? <a href="<%= ctx %>/register">Create an account</a>
            </p>
        </div>
    </div>
</main>

<jsp:include page="/includes/footer.jsp" />
</body>
</html>
