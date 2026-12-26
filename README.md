# FoodieHub - Online Food Ordering System

A beginner-friendly **Advanced Java** web application built using **Java 17, Servlets, JSP, JDBC, MySQL, Maven, and Apache Tomcat 10.1** following the **MVC (Model-View-Controller)** architecture.

---

## Features

### Customer Features
- Browse delicious food items with images, descriptions, categories, and prices
- Filter menu items by category (`Pizza`, `Burgers`, `Pasta & Noodles`, `Indian Specials`, `Sides`, `Desserts`, `Drinks`)
- Search dishes by keyword
- Register a new customer account, login, and logout
- Shopping cart stored in `HttpSession` (add, update quantity, remove item, clear cart)
- Place orders with delivery address, phone number, and payment method
- View personal order history with live status badges and a 4-step progress tracker

### Admin Features
- Dedicated Admin Dashboard with summary KPI cards (Revenue, Total Orders, Menu Items, Customers)
- Full **CRUD** for food items (View, Add, Edit, Delete) with live image preview
- View all customer orders with ordered items, customer contact details, and delivery address
- Update order status (`Pending`, `Preparing`, `Out for Delivery`, `Delivered`, `Cancelled`)

---

## Tech Stack
- **Java JDK 17**
- **Jakarta Servlets 6.0 & JSP 3.1** (for **Apache Tomcat 10.1**)
- **JDBC** with `mysql-connector-j` 8.4.0
- **MySQL** database named `foodiehub_db`
- **Maven** build tool (`pom.xml` creates `target/foodiehub.war`)
- **Simple HTML, CSS, and Vanilla JavaScript** (no heavy frameworks)

---

## Folder Structure (MVC Architecture)

```text
foodiehub/
├── pom.xml                                      # Maven configuration & dependencies
├── README.md                                    # Setup guide & simple code explanation
├── sql/
│   └── foodiehub_db.sql                         # Database schema + sample data
└── src/main/
    ├── java/com/foodiehub/
    │   ├── util/                                # Helper classes
    │   │   ├── DBConnection.java                # Connects Java to MySQL via JDBC
    │   │   ├── PasswordUtil.java                # Hashes passwords with SHA-256
    │   │   └── HtmlUtil.java                    # Escapes HTML safely for JSP output
    │   ├── model/                               # MODEL (Java data classes / POJOs)
    │   │   ├── User.java
    │   │   ├── FoodItem.java
    │   │   ├── CartItem.java
    │   │   ├── Order.java
    │   │   └── OrderItem.java
    │   ├── dao/                                 # DAO (SQL queries using JDBC)
    │   │   ├── UserDAO.java
    │   │   ├── FoodItemDAO.java
    │   │   └── OrderDAO.java
    │   └── controller/                          # CONTROLLER (Servlets handling HTTP requests)
    │       ├── HomeServlet.java                 # /home
    │       ├── RegisterServlet.java             # /register
    │       ├── LoginServlet.java                # /login
    │       ├── LogoutServlet.java               # /logout
    │       ├── CartServlet.java                 # /cart
    │       ├── OrderServlet.java                # /orders
    │       ├── AdminDashboardServlet.java       # /admin/dashboard
    │       ├── AdminFoodServlet.java            # /admin/foods
    │       └── AdminOrderServlet.java           # /admin/orders
    └── webapp/                                  # VIEW (JSP pages, CSS, JS, images)
        ├── WEB-INF/web.xml
        ├── css/style.css
        ├── js/script.js
        ├── images/
        ├── includes/
        │   ├── navbar.jsp
        │   └── footer.jsp
        ├── index.jsp                            # Redirects to /home
        ├── menu.jsp                             # Main customer menu page
        ├── login.jsp
        ├── register.jsp
        ├── cart.jsp
        ├── orders.jsp
        └── admin/
            ├── dashboard.jsp
            ├── foods.jsp
            ├── food-form.jsp
            └── orders.jsp
```

---

## Setup Instructions (Step-by-Step)

### Step 1: Set Up the MySQL Database
1. Start your MySQL Server.
2. Open **MySQL Workbench** (or MySQL Command Line).
3. Open and run `sql/foodiehub_db.sql`.
   - This creates the database `foodiehub_db`
   - Creates 4 tables: `users`, `food_items`, `orders`, `order_items`
   - Inserts 2 demo accounts, 12 sample food items, and 1 sample order.

### Step 2: Check Database Username & Password
Open `src/main/java/com/foodiehub/util/DBConnection.java`:
```java
private static final String DEFAULT_URL =
        "jdbc:mysql://localhost:3306/foodiehub_db?useSSL=false&allowPublicKeyRetrieval=true&serverTimezone=UTC";
private static final String DEFAULT_USER = "root";
private static final String DEFAULT_PASSWORD = "root";
```
If your MySQL password is different (for example empty `""` or `"1234"`), update `DEFAULT_PASSWORD` — **or** set environment variables `FOODIEHUB_DB_USER` and `FOODIEHUB_DB_PASSWORD`.

### Step 3: Build the WAR File Using Maven
Open a terminal inside the `foodiehub` folder and run:
```bash
mvn clean package
```
When it succeeds, Maven generates:
```text
target/foodiehub.war
```

### Step 4: Deploy on Apache Tomcat 10.1
1. Copy `target/foodiehub.war` into your Tomcat `webapps/` folder:
   ```text
   <tomcat-10.1-folder>/webapps/foodiehub.war
   ```
2. Start Tomcat:
   - Windows: run `bin/startup.bat`
   - Linux/macOS: run `bin/startup.sh`
3. Open your browser and visit:
   ```text
   http://localhost:8080/foodiehub/
   ```

> **Tip (Eclipse / IntelliJ):** Import this folder as an **Existing Maven Project**, configure **Apache Tomcat 10.1** as the server runtime, and click **Run on Server**.

---

## Demo Login Accounts

| Role     | Email                    | Password      |
|----------|--------------------------|---------------|
| Admin    | `admin@foodiehub.com`    | `admin123`    |
| Customer | `customer@foodiehub.com` | `customer123` |

---

## How MVC Works in FoodieHub (Simple Explanation for Presentation)

When a customer clicks **Menu**, **Add to Cart**, or **Place Order**, the request follows a simple 3-step flow:

```text
Browser  --->  Servlet (Controller)  --->  DAO (JDBC + SQL)  --->  MySQL (foodiehub_db)
Browser  <---  JSP Page (View)       <---  Model Objects     <---  ResultSet rows
```

1. **Model (`com.foodiehub.model`)**: Simple Java classes holding data (`User`, `FoodItem`, `CartItem`, `Order`, `OrderItem`).
2. **View (`src/main/webapp/*.jsp`)**: HTML + simple JSP code that displays data nicely to the user.
3. **Controller (`com.foodiehub.controller`)**: Servlets that receive form/URL requests, validate inputs, call DAO methods, and forward or redirect to a JSP page.
4. **DAO (`com.foodiehub.dao`)**: Classes that keep all SQL queries in one place using `PreparedStatement` (which also prevents SQL injection).

---

## Beginner Explanation of Every Important Java File

| File | What it does | Why it is needed | Connects with |
|------|--------------|------------------|---------------|
| `DBConnection.java` | Opens a JDBC `Connection` to `foodiehub_db`. | Avoids repeating DB URL/user/password in every DAO. | Used by `UserDAO`, `FoodItemDAO`, `OrderDAO`. |
| `PasswordUtil.java` | Converts passwords into SHA-256 hex strings using Java's built-in `MessageDigest`. | Never stores plain-text passwords in MySQL. | Used by `RegisterServlet`, `LoginServlet`. |
| `HtmlUtil.java` | Escapes `<`, `>`, `&`, `"`, `'` and builds safe image URLs. | Prevents broken HTML or script injection inside JSPs. | Used by JSP pages. |
| `UserDAO.java` | Runs SQL queries to check email, register user, login, and count customers. | Keeps user SQL queries separate from Servlets. | Called by `RegisterServlet`, `LoginServlet`, `AdminDashboardServlet`. |
| `FoodItemDAO.java` | Full CRUD (`INSERT`, `SELECT`, `UPDATE`, `DELETE`) on `food_items`. | Powers both customer menu and admin food management. | Called by `HomeServlet`, `CartServlet`, `AdminFoodServlet`, `AdminDashboardServlet`. |
| `OrderDAO.java` | Inserts into `orders` and `order_items` in a transaction, fetches order history, updates status, sums revenue. | Ensures both tables save together (`commit` / `rollback`). | Called by `OrderServlet`, `AdminOrderServlet`, `AdminDashboardServlet`. |
| `HomeServlet.java` | Reads optional `category` and `search` params and loads menu items. | Keeps database code out of `menu.jsp`. | Calls `FoodItemDAO`, forwards to `menu.jsp`. |
| `RegisterServlet.java` | Validates registration form, hashes password, saves new `CUSTOMER`. | Creates customer accounts safely. | Calls `UserDAO`, `PasswordUtil`, redirects to `/login`. |
| `LoginServlet.java` | Checks email + hashed password and stores `User` in `HttpSession`. | Authenticates both customers and admins. | Calls `UserDAO`, redirects Admin to `/admin/dashboard`, Customer to `/home`. |
| `LogoutServlet.java` | Calls `session.invalidate()`. | Logs user out cleanly. | Redirects to `/home`. |
| `CartServlet.java` | Handles `add`, `update`, `remove`, and `clear` on the session cart list. | Lets customers adjust their cart before checkout. | Calls `FoodItemDAO`, displays `cart.jsp`. |
| `OrderServlet.java` | Shows customer order history (`GET`) and places a new order (`POST`). | Saves orders to MySQL and clears cart after success. | Calls `OrderDAO`, forwards to `orders.jsp`. |
| `AdminDashboardServlet.java` | Loads total foods, orders, customers, revenue, and recent orders. | Shows overview stats for admin. | Calls all 3 DAOs, forwards to `admin/dashboard.jsp`. |
| `AdminFoodServlet.java` | Admin CRUD controller for food items (`list`, `new`, `edit`, `add`, `update`, `delete`). | Lets admin manage the menu easily. | Calls `FoodItemDAO`, uses `admin/foods.jsp` & `admin/food-form.jsp`. |
| `AdminOrderServlet.java` | Shows all customer orders and updates order status. | Lets admin track and fulfill orders. | Calls `OrderDAO`, forwards to `admin/orders.jsp`. |
