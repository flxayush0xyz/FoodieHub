<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="java.net.URLEncoder" %>
<%@ page import="com.foodiehub.model.FoodItem" %>
<%@ page import="com.foodiehub.util.HtmlUtil" %>
<%
    List<FoodItem> foodList = (List<FoodItem>) request.getAttribute("foodList");
    List<String> categories = (List<String>) request.getAttribute("categories");
    String selectedCategory = (String) request.getAttribute("selectedCategory");
    String searchText = (String) request.getAttribute("searchText");

    if (selectedCategory == null) selectedCategory = "All";
    if (searchText == null) searchText = "";
    String ctx = request.getContextPath();
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>FoodieHub - Order Delicious Food Online</title>
    <link rel="stylesheet" href="<%= ctx %>/css/style.css">
</head>
<body>

<jsp:include page="/includes/navbar.jsp" />

<main class="container">
    <!-- Hero Banner -->
    <section class="hero">
        <div class="hero-content">
            <span class="hero-tag">&#128293; Fresh &bull; Hot &bull; Delivered Fast</span>
            <h1>Craving something delicious? Order it in seconds.</h1>
            <p>
                Explore pizzas, burgers, biryani, pasta, desserts, and chilled drinks prepared fresh
                and delivered right to your door.
            </p>

            <form class="search-form" action="<%= ctx %>/home" method="get">
                <input type="text" name="search"
                       placeholder="Search pizza, burger, biryani, coffee..."
                       value="<%= HtmlUtil.escape(searchText) %>">
                <button type="submit" class="btn btn-primary">Search</button>
            </form>

            <div class="hero-stats">
                <div><strong>30 min</strong>Avg. Delivery</div>
                <div><strong><%= (foodList != null) ? foodList.size() : 0 %>+</strong>Menu Dishes</div>
                <div><strong>100% Fresh</strong>Daily Kitchen</div>
            </div>
        </div>
    </section>

    <!-- Customer Quick Hub Bar -->
    <section class="hub-bar">
        <a class="hub-card" href="<%= ctx %>/home#menu-section">
            <span class="hub-icon">&#127829;</span>
            <div>
                <strong>Order Food</strong>
                <span>Browse &amp; search menu</span>
            </div>
        </a>
        <a class="hub-card" href="<%= ctx %>/cart">
            <span class="hub-icon">&#128722;</span>
            <div>
                <strong>Shopping Cart</strong>
                <span>Checkout your items</span>
            </div>
        </a>
        <a class="hub-card" href="<%= ctx %>/orders">
            <span class="hub-icon">&#128230;</span>
            <div>
                <strong>My Orders</strong>
                <span>Track order status</span>
            </div>
        </a>
    </section>

    <!-- Menu Section -->
    <section class="section" id="menu-section">
        <div class="section-header">
            <div>
                <h2 class="section-title">Explore Our Menu</h2>
                <p class="section-subtitle">
                    <% if (!searchText.isEmpty()) { %>
                        Showing results for "<%= HtmlUtil.escape(searchText) %>"
                    <% } else if (!"All".equals(selectedCategory)) { %>
                        Category: <%= HtmlUtil.escape(selectedCategory) %>
                    <% } else { %>
                        Pick your favorite category and add dishes to your cart.
                    <% } %>
                </p>
            </div>
            <% if (!searchText.isEmpty() || !"All".equals(selectedCategory)) { %>
                <a class="btn btn-secondary btn-sm" href="<%= ctx %>/home">Clear Filters</a>
            <% } %>
        </div>

        <!-- Category Filter Pills -->
        <div class="category-pills">
            <a class="pill <%= "All".equals(selectedCategory) ? "active" : "" %>"
               href="<%= ctx %>/home">All Items</a>
            <% if (categories != null) {
                for (String cat : categories) {
                    String encodedCat = URLEncoder.encode(cat, "UTF-8");
                    boolean isActive = cat.equals(selectedCategory);
            %>
                <a class="pill <%= isActive ? "active" : "" %>"
                   href="<%= ctx %>/home?category=<%= encodedCat %>">
                    <%= HtmlUtil.escape(cat) %>
                </a>
            <%  }
               } %>
        </div>

        <!-- Food Items Grid -->
        <% if (foodList == null || foodList.isEmpty()) { %>
            <div class="empty-state">
                <div class="emoji">&#127869;</div>
                <h3>No food items found</h3>
                <p>Try searching for another dish or browse all menu items.</p>
                <a href="<%= ctx %>/home" class="btn btn-primary">View Full Menu</a>
            </div>
        <% } else { %>
            <div class="food-grid">
                <% for (FoodItem food : foodList) { %>
                    <article class="food-card">
                        <div class="food-image-wrap">
                            <img src="<%= HtmlUtil.safeImageUrl(ctx, food.getImageUrl()) %>"
                                 alt="<%= HtmlUtil.escape(food.getName()) %>"
                                 onerror="this.src='<%= ctx %>/images/default-food.svg'">
                            <span class="food-category"><%= HtmlUtil.escape(food.getCategory()) %></span>
                        </div>

                        <div class="food-body">
                            <h3><%= HtmlUtil.escape(food.getName()) %></h3>
                            <p class="food-desc"><%= HtmlUtil.escape(food.getDescription()) %></p>

                            <div class="food-footer">
                                <span class="price">&#8377;<%= String.format("%.2f", food.getPrice()) %></span>

                                <form action="<%= ctx %>/cart" method="post">
                                    <input type="hidden" name="action" value="add">
                                    <input type="hidden" name="foodId" value="<%= food.getId() %>">
                                    <input type="hidden" name="quantity" value="1">
                                    <button type="submit" class="btn btn-primary btn-sm">+ Add to Cart</button>
                                </form>
                            </div>
                        </div>
                    </article>
                <% } %>
            </div>
        <% } %>
    </section>
</main>

<jsp:include page="/includes/footer.jsp" />
</body>
</html>
