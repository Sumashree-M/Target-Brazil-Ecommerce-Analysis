-- section 1 : intial exploration
-- Check the structure & characteristics of the dataset.
USE olist_ecommerce;
SHOW TABLES;
-- Data type of all columns in the "customers" table.
DESCRIBE customers;
-- Get the time range between which the orders were placed.
SELECT
    MIN(order_purchase_timestamp) AS first_order_date,
    MAX(order_purchase_timestamp) AS last_order_date
FROM orders;
-- Count the cities & states of customers who ordered during the given period.
SELECT
    COUNT(DISTINCT c.customer_city) AS total_cities,
    COUNT(DISTINCT c.customer_state) AS total_states
FROM customers c
INNER JOIN orders o
    ON c.customer_id = o.customer_id;
    
-- Section 2 - In-depth Exploration 
-- Identify trends in the number of orders placed over the years.
SELECT
    YEAR(order_purchase_timestamp) AS order_year,
    COUNT(order_id) AS total_orders
FROM orders
GROUP BY YEAR(order_purchase_timestamp)
ORDER BY order_year;

-- Detect any monthly seasonality in the number of orders.
SELECT MONTH(order_purchase_timestamp) AS order_month,
    MONTHNAME(order_purchase_timestamp) AS month_name,
    COUNT(order_id) AS total_orders
FROM orders GROUP BY MONTH(order_purchase_timestamp),
    MONTHNAME(order_purchase_timestamp) ORDER BY order_month;

-- Determine the time of day when Brazilian customers mostly place orders
SELECT
    CASE
        WHEN HOUR(order_purchase_timestamp) BETWEEN 0 AND 5
            THEN 'Dawn'
        WHEN HOUR(order_purchase_timestamp) BETWEEN 6 AND 11
            THEN 'Morning'
        WHEN HOUR(order_purchase_timestamp) BETWEEN 12 AND 17
            THEN 'Afternoon'
        ELSE 'Night'
    END AS time_of_day,
    COUNT(order_id) AS total_orders
FROM orders
GROUP BY time_of_day
ORDER BY total_orders DESC;

-- Section 3 - Evolution of E-commerce Orders in Brazil
-- Month-on-month number of orders placed in each state.
SELECT
    c.customer_state,
    YEAR(o.order_purchase_timestamp) AS order_year,
    MONTH(o.order_purchase_timestamp) AS order_month,
    COUNT(DISTINCT o.order_id) AS total_orders
FROM orders o
JOIN customers c
    ON o.customer_id = c.customer_id
GROUP BY
    c.customer_state,
    YEAR(o.order_purchase_timestamp),
    MONTH(o.order_purchase_timestamp)
ORDER BY
    c.customer_state,
    order_year,
    order_month;
SELECT c.customer_state, COUNT(DISTINCT o.order_id) AS total_orders FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
GROUP BY c.customer_state
ORDER BY total_orders DESC;

-- Distribution of customers across all states.
SELECT customer_state, COUNT(DISTINCT customer_unique_id) AS total_customers FROM customers
GROUP BY customer_state
ORDER BY total_customers DESC;

-- Section 4 - Impact on Economy
-- Analyze money movement by looking at order prices, freight, and other factors.
SELECT SUM(price) AS total_product_value,
    SUM(freight_value) AS total_freight_value,
    SUM(price + freight_value) AS total_order_value,
    AVG(price) AS average_product_price,
    AVG(freight_value) AS average_freight FROM order_items;

-- Calculate the percentage increase in the cost of orders from 2017 to 2018 
SELECT YEAR(o.order_purchase_timestamp) AS order_year,
    SUM(oi.price + oi.freight_value) AS total_order_cost FROM orders o
JOIN order_items oi ON o.order_id = oi.order_id
WHERE MONTH(o.order_purchase_timestamp) BETWEEN 1 AND 8
AND YEAR(o.order_purchase_timestamp) IN (2017, 2018)
GROUP BY YEAR(o.order_purchase_timestamp)
ORDER BY order_year;
SELECT ROUND(
        (
            (8643531.14 - 3610270.15)
            / 3610270.15
        ) * 100,
        2
    ) AS percentage_increase;

-- Calculate the total & average value of order prices and freight for each state.
SELECT c.customer_state,
    SUM(oi.price) AS total_product_value,
    AVG(oi.price) AS average_product_price,
    SUM(oi.freight_value) AS total_freight_value,
    AVG(oi.freight_value) AS average_freight FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.customer_state
ORDER BY total_product_value DESC;

-- Section 5 - Analysis on Sales, Freight, and Delivery Time
-- Calculate the delivery time and the difference between estimated and actual delivery dates.
SELECT
    AVG(DATEDIFF(
        order_delivered_customer_date,
        order_purchase_timestamp
    )) AS average_delivery_days,

    AVG(DATEDIFF(
        order_estimated_delivery_date,
        order_delivered_customer_date
    )) AS average_days_early FROM orders
WHERE order_status = 'delivered'
AND order_delivered_customer_date IS NOT NULL
AND order_estimated_delivery_date IS NOT NULL;

-- Identify the top 5 states with the highest & lowest average freight values.
SELECT c.customer_state,
    ROUND(AVG(oi.freight_value), 2) AS average_freight FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.customer_state
ORDER BY average_freight DESC
LIMIT 5;

SELECT c.customer_state,
    ROUND(AVG(oi.freight_value), 2) AS average_freight FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
JOIN order_items oi ON o.order_id = oi.order_id
GROUP BY c.customer_state
ORDER BY average_freight ASC
LIMIT 5;

-- Identify the top 5 states with the highest & lowest average delivery times.
SELECT c.customer_state,
    ROUND(
        AVG(DATEDIFF(
            o.order_delivered_customer_date,
            o.order_purchase_timestamp
        )), 2
    ) AS average_delivery_days FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
WHERE o.order_status = 'delivered'
AND o.order_delivered_customer_date IS NOT NULL
GROUP BY c.customer_state
ORDER BY average_delivery_days DESC
LIMIT 5;
SELECT c.customer_state,
    ROUND(
        AVG(DATEDIFF(
            o.order_delivered_customer_date,
            o.order_purchase_timestamp
        )), 2
    ) AS average_delivery_days FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
WHERE o.order_status = 'delivered'
AND o.order_delivered_customer_date IS NOT NULL
GROUP BY c.customer_state
ORDER BY average_delivery_days ASC
LIMIT 5;

-- Identify the top 5 states where delivery is faster than the estimated date.
SELECT c.customer_state,
    ROUND(
        AVG(DATEDIFF(
            o.order_estimated_delivery_date,
            o.order_delivered_customer_date
        )), 2
    ) AS average_days_early FROM orders o
JOIN customers c ON o.customer_id = c.customer_id
WHERE o.order_status = 'delivered'
AND o.order_delivered_customer_date IS NOT NULL
AND o.order_estimated_delivery_date IS NOT NULL
AND o.order_delivered_customer_date < o.order_estimated_delivery_date
GROUP BY c.customer_state
ORDER BY average_days_early DESC
LIMIT 5;

-- Section 6 - Analysis Based on Payments
-- Month-on-month number of orders placed using different payment types.
SELECT MONTH(o.order_purchase_timestamp) AS order_month,
    p.payment_type,
    COUNT(DISTINCT o.order_id) AS total_orders FROM orders o
JOIN payments p ON o.order_id = p.order_id
GROUP BY MONTH(o.order_purchase_timestamp),
    p.payment_type
ORDER BY order_month, total_orders DESC;

-- Number of orders based on payment installments.
SELECT payment_installments,
    COUNT(DISTINCT order_id) AS total_orders FROM payments
GROUP BY payment_installments
ORDER BY payment_installments;