<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.foodiehub.model.CartItem" %>
<%@ page import="com.foodiehub.model.User" %>
<%@ page import="com.foodiehub.util.HtmlUtil" %>
<%
    List<CartItem> cart = (List<CartItem>) request.getAttribute("cart");
    User currentUser = (User) session.getAttribute("user");
    String ctx = request.getContextPath();

    double subtotal = 0.0;
    if (cart != null) {
        for (CartItem item : cart) {
            subtotal += item.getSubtotal();
        }
    }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Your Cart - FoodieHub</title>
    <link rel="stylesheet" href="<%= ctx %>/css/style.css">
</head>
<body>

<jsp:include page="/includes/navbar.jsp" />

<main class="container section">
    <div class="section-header">
        <div>
            <h2 class="section-title">Your Shopping Cart</h2>
            <p class="section-subtitle">Review your dishes, adjust quantities, and place your order.</p>
        </div>
        <a href="<%= ctx %>/home" class="btn btn-secondary btn-sm">&larr; Continue Ordering</a>
    </div>

    <% if (cart == null || cart.isEmpty()) { %>
        <div class="empty-state">
            <div class="emoji">&#128722;</div>
            <h3>Your cart is empty</h3>
            <p>Looks like you haven't added any tasty dishes yet.</p>
            <a href="<%= ctx %>/home" class="btn btn-primary">Browse Menu</a>
        </div>
    <% } else { %>
        <div class="cart-layout">
            <!-- Left: Cart Items Table -->
            <div class="card">
                <div class="table-wrap">
                    <table>
                        <thead>
                            <tr>
                                <th>Dish</th>
                                <th>Price</th>
                                <th>Quantity</th>
                                <th>Subtotal</th>
                                <th>Action</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% for (CartItem item : cart) { %>
                                <tr>
                                    <td>
                                        <div style="display: flex; align-items: center; gap: 0.75rem;">
                                            <img class="table-thumb"
                                                 src="<%= HtmlUtil.safeImageUrl(ctx, item.getFoodItem().getImageUrl()) %>"
                                                 alt="<%= HtmlUtil.escape(item.getFoodItem().getName()) %>"
                                                 onerror="this.src='<%= ctx %>/images/default-food.svg'">
                                            <div>
                                                <strong><%= HtmlUtil.escape(item.getFoodItem().getName()) %></strong>
                                                <div style="font-size: 0.8rem; color: var(--muted);">
                                                    <%= HtmlUtil.escape(item.getFoodItem().getCategory()) %>
                                                </div>
                                            </div>
                                        </div>
                                    </td>
                                    <td>&#8377;<%= String.format("%.2f", item.getFoodItem().getPrice()) %></td>
                                    <td>
                                        <form class="qty-control" action="<%= ctx %>/cart" method="post">
                                            <input type="hidden" name="action" value="update">
                                            <input type="hidden" name="foodId" value="<%= item.getFoodItem().getId() %>">
                                            <input type="number" name="quantity" class="qty-input"
                                                   value="<%= item.getQuantity() %>" min="1" max="50">
                                            <button type="submit" class="btn btn-secondary btn-sm">Update</button>
                                        </form>
                                    </td>
                                    <td><strong>&#8377;<%= String.format("%.2f", item.getSubtotal()) %></strong></td>
                                    <td>
                                        <form action="<%= ctx %>/cart" method="post">
                                            <input type="hidden" name="action" value="remove">
                                            <input type="hidden" name="foodId" value="<%= item.getFoodItem().getId() %>">
                                            <button type="submit" class="btn btn-danger btn-sm">Remove</button>
                                        </form>
                                    </td>
                                </tr>
                            <% } %>
                        </tbody>
                    </table>
                </div>

                <div style="margin-top: 1rem; text-align: right;">
                    <form action="<%= ctx %>/cart" method="post" style="display: inline;">
                        <input type="hidden" name="action" value="clear">
                        <button type="submit" class="btn btn-danger btn-sm">Clear Entire Cart</button>
                    </form>
                </div>
            </div>

            <!-- Right: Checkout Summary Form -->
            <div class="card summary-card">
                <h3 style="margin-bottom: 0.8rem;">Order Summary</h3>
                <div class="summary-row">
                    <span>Items Total</span>
                    <span>&#8377;<%= String.format("%.2f", subtotal) %></span>
                </div>
                <div class="summary-row">
                    <span>Delivery Fee</span>
                    <span style="color: var(--success); font-weight: 700;">FREE</span>
                </div>
                <div class="summary-total">
                    <span>Grand Total</span>
                    <span>&#8377;<%= String.format("%.2f", subtotal) %></span>
                </div>

                <% if (currentUser == null) { %>
                    <p style="font-size: 0.9rem; color: var(--muted); margin-bottom: 1rem;">
                        Please login to enter your delivery address and place this order.
                    </p>
                    <a href="<%= ctx %>/login" class="btn btn-primary btn-block">Login to Checkout</a>
                <% } else { %>
                    <form action="<%= ctx %>/orders" method="post">
                        <div class="form-group">
                            <label for="phone">Contact Phone</label>
                            <input type="text" id="phone" name="phone" class="form-control"
                                   value="<%= HtmlUtil.escape(currentUser.getPhone()) %>" required>
                        </div>

                        <div class="form-group">
                            <label for="deliveryAddress">Delivery Address</label>
                            <textarea id="deliveryAddress" name="deliveryAddress" class="form-control"
                                      required><%= HtmlUtil.escape(currentUser.getAddress()) %></textarea>
                        </div>

                        <div class="form-group">
                            <label for="paymentMethod">Payment Method</label>
                            <select id="paymentMethod" name="paymentMethod" class="form-control">
                                <option value="Cash on Delivery">Cash on Delivery</option>
                                <option value="UPI">UPI</option>
                                <option value="Credit / Debit Card">Credit / Debit Card</option>
                            </select>
                        </div>

                        <button type="submit" class="btn btn-primary btn-block" style="margin-top: 0.4rem;">
                            Place Order (&#8377;<%= String.format("%.2f", subtotal) %>)
                        </button>
                    </form>
                <% } %>
            </div>
        </div>
    <% } %>
</main>

<jsp:include page="/includes/footer.jsp" />
</body>
</html>
