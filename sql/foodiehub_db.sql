-- =====================================================================
-- FoodieHub - Online Food Ordering System
-- Database Setup Script for MySQL
-- =====================================================================
-- How to run:
--   1. Open MySQL Workbench (or MySQL Command Line Client).
--   2. Run this entire script.
--   3. It creates the foodiehub_db database, all tables, and sample data.
-- =====================================================================

CREATE DATABASE IF NOT EXISTS foodiehub_db;
USE foodiehub_db;

-- Drop tables in safe reverse order (child tables first)
DROP TABLE IF EXISTS order_items;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS food_items;
DROP TABLE IF EXISTS users;

-- ---------------------------------------------------------------------
-- 1. USERS TABLE (stores both customers and admins)
-- ---------------------------------------------------------------------
CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    email VARCHAR(120) NOT NULL UNIQUE,
    password VARCHAR(64) NOT NULL,          -- SHA-256 hash of password
    phone VARCHAR(20) NOT NULL,
    address VARCHAR(255) NOT NULL,
    role VARCHAR(20) NOT NULL DEFAULT 'CUSTOMER', -- 'CUSTOMER' or 'ADMIN'
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ---------------------------------------------------------------------
-- 2. FOOD_ITEMS TABLE (stores menu items)
-- ---------------------------------------------------------------------
CREATE TABLE food_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(120) NOT NULL,
    description VARCHAR(300) NOT NULL,
    category VARCHAR(50) NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    image_url VARCHAR(255) NOT NULL,
    available BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- ---------------------------------------------------------------------
-- 3. ORDERS TABLE (stores each customer order summary)
-- ---------------------------------------------------------------------
CREATE TABLE orders (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    total_amount DECIMAL(10, 2) NOT NULL,
    delivery_address VARCHAR(255) NOT NULL,
    phone VARCHAR(20) NOT NULL,
    payment_method VARCHAR(50) NOT NULL DEFAULT 'Cash on Delivery',
    status VARCHAR(30) NOT NULL DEFAULT 'Pending',
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- ---------------------------------------------------------------------
-- 4. ORDER_ITEMS TABLE (stores each food item inside an order)
-- ---------------------------------------------------------------------
CREATE TABLE order_items (
    id INT AUTO_INCREMENT PRIMARY KEY,
    order_id INT NOT NULL,
    food_id INT NULL,
    food_name VARCHAR(120) NOT NULL,
    quantity INT NOT NULL,
    price DECIMAL(10, 2) NOT NULL,
    FOREIGN KEY (order_id) REFERENCES orders(id) ON DELETE CASCADE,
    FOREIGN KEY (food_id) REFERENCES food_items(id) ON DELETE SET NULL
);

-- =====================================================================
-- SAMPLE DATA
-- =====================================================================

-- Demo Accounts:
--   Admin    -> Email: admin@foodiehub.com     | Password: admin123
--   Customer -> Email: customer@foodiehub.com  | Password: customer123
-- (Passwords are stored as SHA-256 hex hashes computed by PasswordUtil.java)
INSERT INTO users (full_name, email, password, phone, address, role) VALUES
('FoodieHub Admin', 'admin@foodiehub.com',
 '240be518fabd2724ddb6f04eeb1da5967448d7e831c08c8fa822809f74c720a9',
 '9876543210', 'FoodieHub HQ, MG Road, Bengaluru', 'ADMIN'),

('Rahul Sharma', 'customer@foodiehub.com',
 'b041c0aeb35bb0fa4aa668ca5a920b590196fdaf9a00eb852c9b7f4d123cc6d6',
 '9123456780', '221B Park Street, Sector 14, New Delhi', 'CUSTOMER');

-- Sample Menu Items (12 delicious dishes across 6 categories)
INSERT INTO food_items (name, description, category, price, image_url, available) VALUES
('Margherita Pizza',
 'Classic wood-fired crust topped with fresh tomato sauce, mozzarella cheese, and basil leaves.',
 'Pizza', 299.00, 'images/margherita-pizza.svg', TRUE),

('Farmhouse Veggie Pizza',
 'Loaded with crisp bell peppers, sweet corn, red onions, olives, and extra melted mozzarella.',
 'Pizza', 379.00, 'images/farmhouse-pizza.jpg', TRUE),

('Classic Cheese Burger',
 'Juicy grilled patty with cheddar cheese, crisp lettuce, tomatoes, pickles, and signature sauce.',
 'Burgers', 199.00, 'images/cheese-burger.jpg', TRUE),

('Crispy Paneer Burger',
 'Golden spiced paneer fillet layered with mint mayo, crunchy cabbage, and toasted brioche bun.',
 'Burgers', 219.00, 'images/paneer-burger.jpg', TRUE),

('Creamy Alfredo Pasta',
 'Al dente penne tossed in rich garlic parmesan cream sauce with broccoli and herbs.',
 'Pasta & Noodles', 269.00, 'images/alfredo-pasta.jpg', TRUE),

('Veg Hakka Noodles',
 'Stir-fried noodles tossed with crunchy cabbage, carrots, capsicum, soy sauce, and spring onions.',
 'Pasta & Noodles', 189.00, 'images/hakka-noodles.jpg', TRUE),

('Hyderabadi Dum Biryani',
 'Fragrant saffron basmati rice layered with aromatic spices, caramelized onions, and raita.',
 'Indian Specials', 329.00, 'images/dum-biryani.svg', TRUE),

('Butter Paneer Bowl',
 'Soft paneer cubes simmered in velvety tomato-butter gravy served with warm jeera rice.',
 'Indian Specials', 289.00, 'images/butter-paneer.svg', TRUE),

('Loaded Masala Fries',
 'Golden crispy potato fries dusted with tangy masala spices and topped with creamy cheese drizzle.',
 'Sides', 139.00, 'images/masala-fries.svg', TRUE),

('Garlic Cheese Bread',
 'Toasted baguette slices brushed with herb garlic butter and baked under melted mozzarella.',
 'Sides', 159.00, 'images/garlic-bread.svg', TRUE),

('Chocolate Lava Cake',
 'Warm dark chocolate cake with a rich gooey molten center dusted with powdered sugar.',
 'Desserts', 179.00, 'images/lava-cake.jpg', TRUE),

('Iced Cold Coffee',
 'Chilled creamy espresso blended with milk, vanilla ice cream, and drizzled chocolate syrup.',
 'Drinks', 129.00, 'images/cold-coffee.svg', TRUE);

-- Sample Order for the demo customer (so Order History has data immediately)
INSERT INTO orders (user_id, total_amount, delivery_address, phone, payment_method, status)
VALUES (2, 627.00, '221B Park Street, Sector 14, New Delhi', '9123456780', 'UPI', 'Preparing');

INSERT INTO order_items (order_id, food_id, food_name, quantity, price) VALUES
(1, 1, 'Margherita Pizza', 1, 299.00),
(1, 3, 'Classic Cheese Burger', 1, 199.00),
(1, 12, 'Iced Cold Coffee', 1, 129.00);
