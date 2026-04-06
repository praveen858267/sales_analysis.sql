create database projet;
use projet;
CREATE TABLE sales (
    order_id INT,
    product_name VARCHAR(50),
    category VARCHAR(50),
    quantity INT,
    price INT,
    order_date DATE
);

INSERT INTO sales VALUES
(1, 'Laptop', 'Electronics', 2, 50000, '2024-01-10'),
(2, 'Phone', 'Electronics', 3, 20000, '2024-02-15');

-- View data
SELECT * FROM sales;

-- Total revenue
SELECT SUM(quantity * price) AS total_revenue FROM sales;

-- Category-wise sales
SELECT category, SUM(quantity * price) FROM sales GROUP BY category;