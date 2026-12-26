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
    <title>Register - FoodieHub</title>
    <link rel="stylesheet" href="<%= ctx %>/css/style.css">
</head>
<body>

<jsp:include page="/includes/navbar.jsp" />

<main class="container">
    <div class="auth-wrapper" style="max-width: 540px;">
        <div class="auth-card">
            <h2>Create your account</h2>
            <p class="subtitle">Sign up once and enjoy fast food ordering anytime.</p>

            <% if (error != null) { %>
                <div class="alert alert-error" style="margin: 0 0 1rem;">
                    <span><%= HtmlUtil.escape(error) %></span>
                </div>
            <% } %>

            <form action="<%= ctx %>/register" method="post">
                <div class="form-group">
                    <label for="fullName">Full Name</label>
                    <input type="text" id="fullName" name="fullName" class="form-control"
                           placeholder="e.g., Priya Verma" required>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label for="email">Email Address</label>
                        <input type="email" id="email" name="email" class="form-control"
                               placeholder="priya@example.com" required>
                    </div>
                    <div class="form-group">
                        <label for="phone">Phone Number</label>
                        <input type="text" id="phone" name="phone" class="form-control"
                               placeholder="9876543210" required>
                    </div>
                </div>

                <div class="form-group">
                    <label for="address">Default Delivery Address</label>
                    <textarea id="address" name="address" class="form-control"
                              placeholder="House No, Street, City" required></textarea>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label for="password">Password</label>
                        <input type="password" id="password" name="password" class="form-control"
                               placeholder="Min 6 characters" minlength="6" required>
                    </div>
                    <div class="form-group">
                        <label for="confirmPassword">Confirm Password</label>
                        <input type="password" id="confirmPassword" name="confirmPassword" class="form-control"
                               placeholder="Repeat password" minlength="6" required>
                    </div>
                </div>

                <button type="submit" class="btn btn-primary btn-block" style="margin-top: 0.5rem;">
                    Create Account
                </button>
            </form>

            <p class="auth-switch">
                Already have an account? <a href="<%= ctx %>/login">Login here</a>
            </p>
        </div>
    </div>
</main>

<jsp:include page="/includes/footer.jsp" />
</body>
</html>
