-- Task 3: Writing Basic SELECT Queries
-- Objective: Extract data from one or more tables

USE ecommerce_db;

-- 1. Retrieve all customers
SELECT * FROM Customer;

-- 2. Retrieve specific columns
SELECT name, email, phone FROM Customer;

-- 3. Customers from a specific city
SELECT name, address FROM Customer
WHERE address LIKE '%Mumbai%';

-- 4. Products priced above ₹500
SELECT product_id, name, price FROM Product
WHERE price > 500;

-- 5. Products within a price range
SELECT name, price FROM Product
WHERE price BETWEEN 500 AND 2000;

-- 6. Customers with missing phone number
SELECT name, email FROM Customer
WHERE phone = 'N/A' OR phone IS NULL;

-- 7. List all products sorted by price (low to high)
SELECT product_id, name, price FROM Product
ORDER BY price ASC;

-- 8. List customers sorted by name (descending)
SELECT * FROM Customer
ORDER BY name DESC;

-- 9. Display top 3 most expensive products
SELECT name, price FROM Product
ORDER BY price DESC
LIMIT 3;

-- 10. Display first 2 customers
SELECT * FROM Customer
LIMIT 2;

-- 11. Get all orders with customer names
SELECT Orders.order_id, Customer.name AS customer_name, Orders.order_date
FROM Orders
JOIN Customer ON Orders.customer_id = Customer.customer_id;

-- 12. Get order details with product names
SELECT Orders.order_id, Product.name AS product_name, Order_Details.quantity
FROM Order_Details
JOIN Orders ON Order_Details.order_id = Orders.order_id
JOIN Product ON Order_Details.product_id = Product.product_id;
