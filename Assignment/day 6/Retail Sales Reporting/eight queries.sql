-- Find the top 5 products by revenue.
-- for sql server
-- SELECT TOP 5
--     p.product_id,
--     p.product_name,
--     SUM(oi.quantity * oi.unit_price) AS total_revenue
-- FROM products p
-- JOIN order_items oi
--     ON p.product_id = oi.product_id
-- GROUP BY
--     p.product_id,
--     p.product_name
-- ORDER BY total_revenue DESC;

SELECT
    p.product_id,
    p.product_name,
    SUM(oi.quantity * oi.unit_price) AS total_revenue
FROM products p
JOIN order_items oi
    ON p.product_id = oi.product_id
GROUP BY
    p.product_id,
    p.product_name
ORDER BY total_revenue DESC
LIMIT 5;

-- Generate month-wise sales 
SELECT
    YEAR(o.order_date) AS sales_year,
    MONTH(o.order_date) AS sales_month,
    SUM(oi.quantity * oi.unit_price) AS monthly_sales
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY
    YEAR(o.order_date),
    MONTH(o.order_date)
ORDER BY
    sales_year,
    sales_month;

-- Find customers who have placed more than three orders using HAVING.    
SELECT
	c.customer_id,
	c.customer_name,
	COUNT(o.order_id) AS total_orders
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.customer_name
HAVING COUNT(o.order_id) > 3;

-- Find the average basket value per city.
SELECT
    c.city,
    ROUND(
        AVG(order_total),
        2
    ) AS average_basket_value
FROM customers c
JOIN orders o
    ON c.customer_id = o.customer_id
JOIN (
    SELECT
        order_id,
        SUM(quantity * unit_price) AS order_total
    FROM order_items
    GROUP BY order_id
) oi
    ON o.order_id = oi.order_id
GROUP BY c.city;

-- Find orders without payment using LEFT JOIN.
SELECT
    o.order_id,
    o.customer_id,
    o.order_date
FROM orders o
LEFT JOIN payments p
    ON o.order_id = p.order_id
WHERE p.payment_id IS NULL;

-- Find customers who have not placed any orders. 
SELECT
    c.customer_id,
    c.customer_name,
    c.city
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
WHERE o.order_id IS NULL;

-- Calculate product-category revenue share. 
SELECT
    p.category,
    SUM(oi.quantity * oi.unit_price) AS category_revenue,

    ROUND(
        SUM(oi.quantity * oi.unit_price) * 100.0 /
        NULLIF(
            SUM(SUM(oi.quantity * oi.unit_price)) OVER(),
            0
        ),
        2
    ) AS revenue_percentage

FROM products p
JOIN order_items oi
    ON p.product_id = oi.product_id
GROUP BY p.category;

-- Find the day with the highest sales. 
SELECT
    CAST(o.order_date AS DATE) AS sales_date,
    SUM(oi.quantity * oi.unit_price) AS total_sales
FROM orders o
JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY CAST(o.order_date AS DATE)
ORDER BY total_sales DESC
limit 1;