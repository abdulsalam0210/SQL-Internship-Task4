-- Task 4: Aggregate Functions and Grouping
-- Author: Abdul Salam (alexabdul413@gmail.com)

USE ecommerce;

-- 1️ Total number of users
SELECT COUNT(*) AS total_users FROM users;

-- 2️ Count products under each category
SELECT c.name AS category, COUNT(p.product_id) AS total_products
FROM products AS p
JOIN categories AS c ON p.category_id = c.category_id
GROUP BY c.name;

-- 3️ Average price of products per category
SELECT c.name AS category, ROUND(AVG(p.price), 2) AS average_price
FROM products AS p
JOIN categories AS c ON p.category_id = c.category_id
GROUP BY c.name;

-- 4️ Total order amount per user
SELECT u.username, SUM(o.total_amount) AS total_spent
FROM orders AS o
JOIN users AS u ON o.user_id = u.user_id
GROUP BY u.username;

-- 5️ Number of orders per status
SELECT order_status, COUNT(order_id) AS total_orders
FROM orders
GROUP BY order_status;

-- 6️ Find users who spent more than 1000 in total
SELECT u.username, SUM(o.total_amount) AS total_spent
FROM orders AS o
JOIN users AS u ON o.user_id = u.user_id
GROUP BY u.username
HAVING SUM(o.total_amount) > 1000;

-- 7️ Maximum and minimum product price per category
SELECT c.name AS category,
       MAX(p.price) AS max_price,
       MIN(p.price) AS min_price
FROM products AS p
JOIN categories AS c ON p.category_id = c.category_id
GROUP BY c.name;

-- 8️ Count distinct payment methods used
SELECT COUNT(DISTINCT payment_method) AS unique_payment_methods
FROM payments;

-- 9️ Average rating per product
SELECT p.name AS product_name, ROUND(AVG(r.rating), 2) AS avg_rating
FROM product_reviews AS r
JOIN products AS p ON r.product_id = p.product_id
GROUP BY p.name;

-- 10 Total items sold per product
SELECT p.name AS product_name, SUM(oi.quantity) AS total_quantity_sold
FROM order_items AS oi
JOIN products AS p ON oi.product_id = p.product_id
GROUP BY p.name
ORDER BY total_quantity_sold DESC;

-- ✅ End of Task 4 Script
