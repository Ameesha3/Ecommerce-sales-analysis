# 1. What is the overall sales performance?
SELECT
    ROUND(SUM(revenue), 2) AS total_revenue,
    SUM(quantity) AS total_units_sold,
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(DISTINCT customer_id) AS total_customers,

    ROUND(
        SUM(revenue) / NULLIF(COUNT(DISTINCT order_id), 0),
        2
    ) AS average_order_value,

    ROUND(AVG(discount), 2) AS average_discount,
    ROUND(AVG(delivery_days), 2) AS average_delivery_days,
    ROUND(AVG(customer_rating), 2) AS average_customer_rating
FROM ecommerce_sales;
# 2.How has revenue changed with time?
# 2.1 Revenue by month: 
SELECT DATE_FORMAT(order_date, '%Y-%m') AS month,
       ROUND(SUM(revenue), 2) AS monthly_revenue,
       SUM(quantity) AS units_sold,
       COUNT(DISTINCT order_id) AS orders
FROM ecommerce_sales
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY month;
#2.2 Month-over-month revenue and growth:
WITH monthly AS (
    SELECT DATE_FORMAT(order_date, '%Y-%m') AS month,
           SUM(revenue) AS revenue
    FROM ecommerce_sales
    GROUP BY DATE_FORMAT(order_date, '%Y-%m')
),
lagged AS (
    SELECT month, revenue,
           LAG(revenue) OVER (ORDER BY month) AS previous_month_revenue
    FROM monthly
)
SELECT month,
       ROUND(revenue, 2) AS revenue,
       ROUND(previous_month_revenue, 2) AS previous_month_revenue,
       ROUND(revenue - previous_month_revenue, 2) AS revenue_change,
       ROUND(100 * (revenue - previous_month_revenue)
             / NULLIF(previous_month_revenue, 0), 2) AS mom_growth_pct
FROM lagged
ORDER BY month;
# 2.3 Revenue by year:
SELECT YEAR(order_date) AS year,
       ROUND(SUM(revenue), 2) AS annual_revenue,
       COUNT(DISTINCT order_id) AS orders
FROM ecommerce_sales
GROUP BY YEAR(order_date)
ORDER BY year;
# 2.4 Highest-revenue month:
SELECT DATE_FORMAT(order_date, '%Y-%m') AS month,
       ROUND(SUM(revenue), 2) AS revenue
FROM ecommerce_sales
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY revenue DESC
LIMIT 1;
# 3.Which product categories generate the highest revenue?
#3.1 Category KPI scorecard : 
SELECT product_category,
       ROUND(SUM(revenue), 2) AS revenue,
       SUM(quantity) AS units_sold,
       COUNT(DISTINCT order_id) AS orders,
       ROUND(100 * SUM(revenue) / NULLIF((SELECT SUM(revenue) FROM ecommerce_sales), 0), 2)
           AS revenue_share_pct,
       ROUND(AVG(discount), 2) AS average_discount,
       ROUND(AVG(customer_rating), 2) AS average_rating
FROM ecommerce_sales
GROUP BY product_category
ORDER BY revenue DESC;
#3.2 Revenue rank by category :
SELECT product_category,
       ROUND(SUM(revenue), 2) AS revenue,
       DENSE_RANK() OVER (ORDER BY SUM(revenue) DESC) AS revenue_rank
FROM ecommerce_sales
GROUP BY product_category;
# 3.3 Category performance by region :
SELECT region, product_category,
       ROUND(SUM(revenue), 2) AS revenue,
       SUM(quantity) AS units
FROM ecommerce_sales
GROUP BY region, product_category
ORDER BY region, revenue DESC;
# 4.Which regions contribute the most revenue?
SELECT
    region,
    ROUND(SUM(revenue), 2) AS regional_revenue,
    SUM(quantity) AS units_sold,
    COUNT(DISTINCT order_id) AS orders,

    ROUND(
        100 * SUM(revenue)
        / NULLIF((SELECT SUM(revenue) FROM ecommerce_sales), 0),
        2
    ) AS revenue_contribution_pct,

    ROUND(AVG(delivery_days), 2) AS average_delivery_days,
    ROUND(AVG(customer_rating), 2) AS average_rating
FROM ecommerce_sales
GROUP BY region
ORDER BY regional_revenue DESC;
# 5.Who are the most valuable customers, and how many are repeat customers? 
# 5.1 Customer order and revenue summary :
SELECT customer_id,
       COUNT(DISTINCT order_id) AS order_count,
       ROUND(SUM(revenue), 2) AS customer_revenue,
       SUM(quantity) AS units_purchased,
       ROUND(AVG(customer_rating), 2) AS average_rating
FROM ecommerce_sales
GROUP BY customer_id
ORDER BY customer_revenue DESC;
#5.2 Top 10 customers by revenue :
SELECT customer_id,
       ROUND(SUM(revenue), 2) AS customer_revenue,
       COUNT(DISTINCT order_id) AS order_count
FROM ecommerce_sales
GROUP BY customer_id
ORDER BY customer_revenue DESC
LIMIT 10;
#5.3 Customer spend segments (quartiles) :
WITH customer_revenue AS (
    SELECT customer_id, SUM(revenue) AS revenue
    FROM ecommerce_sales
    GROUP BY customer_id
),
segmented AS (
    SELECT customer_id, revenue,
           NTILE(4) OVER (ORDER BY revenue DESC) AS spend_quartile
    FROM customer_revenue
)
SELECT spend_quartile,
       COUNT(*) AS customers,
       ROUND(SUM(revenue), 2) AS segment_revenue,
       ROUND(AVG(revenue), 2) AS average_customer_revenue
FROM segmented
GROUP BY spend_quartile
ORDER BY spend_quartile;
#6.How do discount levels relate to revenue and customer ratings? 
#6.1 Revenue and order metrics by discount band:
SELECT
    CASE
        WHEN discount = 0 THEN 'No discount'
        WHEN discount <= 0.10 THEN 'Low (0-10%)'
        WHEN discount <= 0.20 THEN 'Medium (10-20%)'
        ELSE 'High (>20%)'
    END AS discount_band,
    COUNT(*) AS records,
    ROUND(SUM(revenue), 2) AS revenue,
    SUM(quantity) AS units,
    ROUND(AVG(revenue), 2) AS average_record_revenue,
    ROUND(AVG(customer_rating), 2) AS average_rating
FROM ecommerce_sales
GROUP BY discount_band
ORDER BY MIN(discount);
# 6.2 Average discount by category : 
SELECT product_category,
       ROUND(AVG(discount), 2) AS average_discount,
       ROUND(SUM(revenue), 2) AS revenue
FROM ecommerce_sales
GROUP BY product_category
ORDER BY average_discount DESC;
# 7.Is delivery time associated with differences in customer ratings?
# 7.1 Delivery performance by region :
SELECT region,
       ROUND(AVG(delivery_days), 2) AS average_delivery_days,
       MIN(delivery_days) AS fastest_delivery,
       MAX(delivery_days) AS slowest_delivery,
       ROUND(AVG(customer_rating), 2) AS average_rating
FROM ecommerce_sales
GROUP BY region
ORDER BY average_delivery_days;
#7.2 Rating distribution :
SELECT customer_rating,
       COUNT(*) AS record_count,
       ROUND(100 * COUNT(*) / (SELECT COUNT(*) FROM ecommerce_sales), 2) AS record_share_pct
FROM  ecommerce_sales
GROUP BY customer_rating
ORDER BY customer_rating;
#7.3 Delivery days vs rating :
SELECT
    CASE
        WHEN delivery_days <= 2 THEN '0-2 days'
        WHEN delivery_days <= 5 THEN '3-5 days'
        WHEN delivery_days <= 8 THEN '6-8 days'
        ELSE '9+ days'
    END AS delivery_band,
    COUNT(*) AS records,
    ROUND(AVG(customer_rating), 2) AS average_rating,
    ROUND(AVG(revenue), 2) AS average_revenue
FROM ecommerce_sales
GROUP BY delivery_band
ORDER BY MIN(delivery_days);
#7.4 Category rating and delivery :
SELECT product_category,
       ROUND(AVG(customer_rating), 2) AS average_rating,
       ROUND(AVG(delivery_days), 2) AS average_delivery_days,
       COUNT(*) AS records
FROM ecommerce_sales
GROUP BY product_category
ORDER BY average_rating DESC;
# 8. Which payment methods are most frequently used and generate the highest revenue?
SELECT
    payment_method,
    COUNT(*) AS records,
    COUNT(DISTINCT order_id) AS orders,
    ROUND(SUM(revenue), 2) AS total_revenue,

    ROUND(
        100 * SUM(revenue)
        / NULLIF((SELECT SUM(revenue) FROM ecommerce_sales), 0),
        2
    ) AS revenue_contribution_pct,

    ROUND(AVG(revenue), 2) AS average_record_revenue
FROM ecommerce_sales
GROUP BY payment_method
ORDER BY total_revenue DESC;
# 9.How concentrated is revenue among top customers and categories?
# 9.1 Top 10 customers' revenue contribution :
WITH customer_revenue AS (
    SELECT
        customer_id,
        SUM(revenue) AS revenue
    FROM ecommerce_sales
    GROUP BY customer_id
),
ranked_customers AS (
    SELECT
        customer_id,
        revenue,
        ROW_NUMBER() OVER (ORDER BY revenue DESC) AS customer_rank
    FROM customer_revenue
)
SELECT
    ROUND(
        SUM(CASE WHEN customer_rank <= 10 THEN revenue ELSE 0 END),
        2
    ) AS top_10_customer_revenue,

    ROUND(SUM(revenue), 2) AS total_customer_revenue,

    ROUND(
        100 * SUM(CASE WHEN customer_rank <= 10 THEN revenue ELSE 0 END)
        / NULLIF(SUM(revenue), 0),
        2
    ) AS top_10_revenue_share_pct
FROM ranked_customers;
# 9.2 Monthly order volume and revenue per order :
SELECT DATE_FORMAT(order_date, '%Y-%m') AS month,
       COUNT(DISTINCT order_id) AS orders,
       ROUND(SUM(revenue), 2) AS revenue,
       ROUND(SUM(revenue) / NULLIF(COUNT(DISTINCT order_id), 0), 2) AS revenue_per_order
FROM ecommerce_sales
GROUP BY DATE_FORMAT(order_date, '%Y-%m')
ORDER BY month;
# 10. Which region-category combinations perform best?
WITH region_category_sales AS (
    SELECT
        region,
        product_category,
        SUM(revenue) AS revenue,
        SUM(quantity) AS units_sold,
        AVG(customer_rating) AS average_rating,
        AVG(delivery_days) AS average_delivery_days
    FROM ecommerce_sales
    GROUP BY region, product_category
),
ranked_performance AS (
    SELECT
        region,
        product_category,
        revenue,
        units_sold,
        average_rating,
        average_delivery_days,

        DENSE_RANK() OVER (
            PARTITION BY region
            ORDER BY revenue DESC
        ) AS category_rank_in_region
    FROM region_category_sales
)
SELECT
    region,
    product_category,
    ROUND(revenue, 2) AS revenue,
    units_sold,
    ROUND(average_rating, 2) AS average_rating,
    ROUND(average_delivery_days, 2) AS average_delivery_days,
    category_rank_in_region
FROM ranked_performance
ORDER BY region, category_rank_in_region;