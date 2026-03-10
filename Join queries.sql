--Applying join for data retrieval 
--display products with categories

SELECT 
p.product_name,
c.category_name,
p.price,
p.stock
FROM products p
JOIN categories c
ON p.category_id = c.category_id;

--display orders with customer names

SELECT
o.order_id,
u.name,
o.order_date,
o.total_amount
FROM orders o
JOIN users u
ON o.user_id = u.user_id;

--display order details with products

SELECT
o.order_id,
p.product_name,
oi.quantity,
oi.price
FROM order_items oi
JOIN orders o
ON oi.order_id = o.order_id
JOIN products p
ON oi.product_id = p.product_id;

--display total sales per product

SELECT
p.product_name,
SUM(oi.quantity * oi.price) AS total_sales
FROM order_items oi
JOIN products p
ON oi.product_id = p.product_id
GROUP BY p.product_name;

--display customer who placed most orders

SELECT
u.name,
COUNT(o.order_id) AS total_orders
FROM users u
JOIN orders o
ON u.user_id = o.user_id
GROUP BY u.name
ORDER BY total_orders DESC
LIMIT 1;

--display total revenue

SELECT
SUM(total_amount) AS total_revenue
FROM orders;