<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.foodiehub.model.FoodItem" %>
<%@ page import="com.foodiehub.util.HtmlUtil" %>
<%
    FoodItem foodItem = (FoodItem) request.getAttribute("foodItem");
    boolean isEdit = (foodItem != null);
    String ctx = request.getContextPath();

    String name = isEdit ? foodItem.getName() : "";
    String description = isEdit ? foodItem.getDescription() : "";
    String category = isEdit ? foodItem.getCategory() : "Pizza";
    String price = isEdit ? String.format("%.2f", foodItem.getPrice()) : "";
    String imageUrl = isEdit ? foodItem.getImageUrl() : "images/margherita-pizza.svg";
    boolean available = !isEdit || foodItem.isAvailable();

    String[] categoryOptions = {"Pizza", "Burgers", "Pasta & Noodles", "Indian Specials", "Sides", "Desserts", "Drinks"};
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><%= isEdit ? "Edit Food Item" : "Add Food Item" %> - FoodieHub Admin</title>
    <link rel="stylesheet" href="<%= ctx %>/css/style.css">
</head>
<body>

<jsp:include page="/includes/admin-navbar.jsp" />

<main class="container section">
    <div class="section-header">
        <div>
            <h2 class="section-title"><%= isEdit ? "Edit Food Item" : "Add New Food Item" %></h2>
            <p class="section-subtitle">Fill in the dish details below and click Save.</p>
        </div>
        <a href="<%= ctx %>/admin/foods" class="btn btn-secondary btn-sm">&larr; Back to Food List</a>
    </div>

    <div class="card" style="max-width: 720px;">
        <form action="<%= ctx %>/admin/foods" method="post">
            <input type="hidden" name="action" value="<%= isEdit ? "update" : "add" %>">
            <% if (isEdit) { %>
                <input type="hidden" name="id" value="<%= foodItem.getId() %>">
            <% } %>

            <div class="form-row">
                <div class="form-group">
                    <label for="name">Dish Name</label>
                    <input type="text" id="name" name="name" class="form-control"
                           value="<%= HtmlUtil.escape(name) %>" placeholder="e.g., Paneer Tikka Pizza" required>
                </div>

                <div class="form-group">
                    <label for="category">Category</label>
                    <select id="category" name="category" class="form-control" required>
                        <% for (String opt : categoryOptions) { %>
                            <option value="<%= opt %>" <%= opt.equals(category) ? "selected" : "" %>>
                                <%= opt %>
                            </option>
                        <% } %>
                    </select>
                </div>
            </div>

            <div class="form-group">
                <label for="description">Short Description</label>
                <textarea id="description" name="description" class="form-control"
                          placeholder="Describe ingredients and flavor..." required><%= HtmlUtil.escape(description) %></textarea>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label for="price">Price (&#8377;)</label>
                    <input type="number" step="0.01" min="1" id="price" name="price" class="form-control"
                           value="<%= price %>" placeholder="299.00" required>
                </div>

                <div class="form-group">
                    <label for="sampleImage">Quick Pick Built-in Image</label>
                    <select id="sampleImage" class="form-control" onchange="pickSampleImage(this, '<%= ctx %>')">
                        <option value="">-- Choose a sample image --</option>
                        <option value="images/margherita-pizza.svg">Margherita Pizza</option>
                        <option value="images/farmhouse-pizza.jpg">Farmhouse Pizza</option>
                        <option value="images/cheese-burger.jpg">Cheese Burger</option>
                        <option value="images/paneer-burger.jpg">Paneer Burger</option>
                        <option value="images/alfredo-pasta.jpg">Alfredo Pasta</option>
                        <option value="images/hakka-noodles.jpg">Hakka Noodles</option>
                        <option value="images/dum-biryani.svg">Dum Biryani</option>
                        <option value="images/butter-paneer.svg">Butter Paneer Bowl</option>
                        <option value="images/masala-fries.svg">Masala Fries</option>
                        <option value="images/garlic-bread.svg">Garlic Cheese Bread</option>
                        <option value="images/lava-cake.jpg">Chocolate Lava Cake</option>
                        <option value="images/cold-coffee.svg">Iced Cold Coffee</option>
                    </select>
                </div>
            </div>

            <div class="form-group">
                <label for="imageUrl">Image Path or URL</label>
                <input type="text" id="imageUrl" name="imageUrl" class="form-control"
                       value="<%= HtmlUtil.escape(imageUrl) %>"
                       oninput="updateImagePreview('<%= ctx %>')"
                       placeholder="images/margherita-pizza.svg or https://...">
                <img id="foodImagePreview" class="image-preview"
                     src="<%= HtmlUtil.safeImageUrl(ctx, imageUrl) %>"
                     alt="Food Preview"
                     onerror="this.src='<%= ctx %>/images/default-food.svg'">
            </div>

            <div class="form-group" style="display: flex; align-items: center; gap: 0.5rem;">
                <input type="checkbox" id="available" name="available" <%= available ? "checked" : "" %>>
                <label for="available" style="margin: 0;">Available for customers to order</label>
            </div>

            <div class="inline-actions" style="margin-top: 1.2rem;">
                <button type="submit" class="btn btn-primary">
                    <%= isEdit ? "Update Food Item" : "Save Food Item" %>
                </button>
                <a href="<%= ctx %>/admin/foods" class="btn btn-secondary">Cancel</a>
            </div>
        </form>
    </div>
</main>

<jsp:include page="/includes/footer.jsp" />
</body>
</html>
