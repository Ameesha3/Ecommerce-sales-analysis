
CREATE DATABASE ecommerce_db;
USE ecommerce_db;
CREATE TABLE ecommerce_sales (
    order_id INT PRIMARY KEY,
    order_date DATE,
    customer_id INT,
    product_category VARCHAR(50),
    region VARCHAR(20),
    quantity INT,
    unit_price DECIMAL(10,2),
    discount DECIMAL(5,2),
    payment_method VARCHAR(20),
    delivery_days INT,
    customer_rating DECIMAL(2,1),
    revenue DECIMAL(12,2)
);
select * from ecommerce_sales;
SELECT
    COUNT(*) AS total_rows,
    COUNT(order_id) AS order_ids,
    COUNT(order_date) AS order_dates,
    COUNT(customer_id) AS customer_ids
FROM ecommerce_sales;
SELECT MIN(order_id), MAX(order_id)
FROM ecommerce_sales;
SELECT
    ROUND(SUM(revenue), 2) AS total_revenue,
    SUM(quantity) AS total_units,
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(DISTINCT customer_id) AS total_customers
FROM ecommerce_sales;
