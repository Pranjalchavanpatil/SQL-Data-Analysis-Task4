
-- Create customers table
CREATE TABLE customers (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(50),
    country VARCHAR(50)
);

INSERT INTO customers VALUES
(1, 'John', 'USA'),
(2, 'Priya', 'India'),
(3, 'David', 'UK'),
(4, 'Riya', 'India');

-- Create orders table
CREATE TABLE orders (
    order_id INT PRIMARY KEY,
    customer_id INT,
    order_date DATE,
    total_amount DECIMAL(10,2),
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id)
);

INSERT INTO orders VALUES
(101, 1, '2024-01-12', 500),
(102, 2, '2024-01-14', 1000),
(103, 3, '2024-02-02', 700),
(104, 1, '2024-02-20', 1200),
(105, 4, '2024-03-05', 900);

-- Create order_items table
CREATE TABLE order_items (
    item_id INT PRIMARY KEY,
    order_id INT,
    product_name VARCHAR(50),
    quantity INT,
    price DECIMAL(10,2),
    FOREIGN KEY (order_id) REFERENCES orders(order_id)
);

INSERT INTO order_items VALUES
(1, 101, 'Laptop', 1, 500),
(2, 102, 'Headphones', 2, 500),
(3, 103, 'Mouse', 1, 700),
(4, 104, 'Phone', 1, 1200),
(5, 105, 'Keyboard', 3, 300);

-- ==========================================================
-- Part A: Basic SQL Queries
-- ==========================================================

-- 1️⃣ SELECT and WHERE
SELECT * FROM customers
WHERE country = 'India';

-- 2️⃣ ORDER BY
SELECT * FROM orders
ORDER BY total_amount DESC;

-- 3️⃣ GROUP BY and Aggregate Functions
SELECT customer_id, SUM(total_amount) AS total_revenue
FROM orders
GROUP BY customer_id;

-- 4️⃣ INNER JOIN
SELECT c.customer_name, o.order_id, o.total_amount
FROM customers c
INNER JOIN orders o ON c.customer_id = o.customer_id;

-- 5️⃣ LEFT JOIN
SELECT c.customer_name, o.order_id
FROM customers c
LEFT JOIN orders o ON c.customer_id = o.customer_id;

-- 6️⃣ Subquery
SELECT customer_name
FROM customers
WHERE customer_id IN (
    SELECT customer_id
    FROM orders
    GROUP BY customer_id
    HAVING SUM(total_amount) > (
        SELECT AVG(total_amount) FROM orders
    )
);

-- 7️⃣ Create View
CREATE VIEW customer_spending AS
SELECT c.customer_name, SUM(o.total_amount) AS total_spent
FROM customers c
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_name;

-- 8️⃣ View Data
SELECT * FROM customer_spending;

-- 9️⃣ Index for Optimization
CREATE INDEX idx_customer_id ON orders(customer_id);
