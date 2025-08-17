--Queries

--Show all users
SELECT * FROM Users;

--Show all available products with stock
SELECT * FROM Products WHERE stock > 0;

--Show items in Alice's cart
SELECT 
    p.name AS product,
    ci.quantity,
    p.price,
    (ci.quantity * p.price) AS total_price
FROM CartItems ci
JOIN Products p ON ci.product_id = p.product_id
WHERE ci.cart_id = 1;

--Show all orders and total amount per order
SELECT 
    o.order_id,
    u.name AS customer,
    o.order_date,
    SUM(oi.quantity * oi.price) AS total_amount
FROM Orders o
JOIN Users u ON o.user_id = u.user_id
JOIN OrderItems oi ON o.order_id = oi.order_id
GROUP BY o.order_id;

--Show total sales by product
SELECT 
    p.name AS product_name,
    SUM(oi.quantity) AS total_sold,
    SUM(oi.quantity * oi.price) AS revenue
FROM OrderItems oi
JOIN Products p ON oi.product_id = p.product_id
GROUP BY p.product_id;

--Update stock after order (example for product_id = 101, quantity ordered = 1)
UPDATE Products
SET stock = stock - 1
WHERE product_id = 101;

--List users who have placed orders
SELECT DISTINCT u.user_id, u.name
FROM Users u
JOIN Orders o ON u.user_id = o.user_id;

--List products that are out of stock
SELECT * FROM Products WHERE stock = 0;

--Count how many products are in each user's cart
SELECT 
    u.name AS user_name,
    COUNT(ci.product_id) AS total_items_in_cart
FROM Users u
JOIN Cart c ON u.user_id = c.user_id
JOIN CartItems ci ON c.cart_id = ci.cart_id
GROUP BY u.user_id;

--Calculate the total cart value for each user
SELECT 
    u.name AS user_name,
    SUM(ci.quantity * p.price) AS total_cart_value
FROM Users u
JOIN Cart c ON u.user_id = c.user_id
JOIN CartItems ci ON c.cart_id = ci.cart_id
JOIN Products p ON ci.product_id = p.product_id
GROUP BY u.user_id;

--Find the product that has sold the least
SELECT 
    p.name,
    SUM(oi.quantity) AS total_sold
FROM OrderItems oi
JOIN Products p ON oi.product_id = p.product_id
GROUP BY p.product_id
ORDER BY total_sold ASC
LIMIT 1;

--Simulate a "Cart Checkout" by showing invoice details
SELECT 
    u.name AS customer,
    p.name AS product,
    ci.quantity,
    p.price,
    (ci.quantity * p.price) AS total_price
FROM CartItems ci
JOIN Cart c ON ci.cart_id = c.cart_id
JOIN Users u ON c.user_id = u.user_id
JOIN Products p ON ci.product_id = p.product_id
WHERE c.cart_id = 1;  -- Replace with dynamic cart_id

--Show product stock levels with a warning for low stock (less than 5)
SELECT 
    name AS product_name,
    stock,
    CASE 
        WHEN stock = 0 THEN 'Out of Stock'
        WHEN stock < 5 THEN 'Low Stock'
        ELSE 'In Stock'
    END AS stock_status
FROM Products;

--List orders placed in a specific month (August 2025)
SELECT 
    o.order_id,
    u.name AS customer,
    o.order_date
FROM Orders o
JOIN Users u ON o.user_id = u.user_id
WHERE strftime('%Y-%m', o.order_date) = '2025-08';


