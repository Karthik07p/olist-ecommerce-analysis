-- 1. How did delivered orders, item sales, and average order value move by month?
SELECT order_month, COUNT(*) AS orders, ROUND(SUM(item_sales), 2) AS sales_brl,
       ROUND(AVG(item_sales), 2) AS average_order_value_brl
FROM orders_clean
WHERE status = 'delivered' AND order_month BETWEEN '2017-01' AND '2018-08'
GROUP BY order_month
ORDER BY order_month;

-- 2. What share of customers placed at least two delivered orders?
WITH customer_orders AS (
    SELECT customer_unique_id, COUNT(*) AS orders
    FROM orders_clean
    WHERE status = 'delivered'
    GROUP BY customer_unique_id
)
SELECT COUNT(*) AS customers,
       SUM(CASE WHEN orders >= 2 THEN 1 ELSE 0 END) AS repeat_customers,
       ROUND(100.0 * AVG(CASE WHEN orders >= 2 THEN 1.0 ELSE 0.0 END), 2) AS repeat_pct
FROM customer_orders;

-- 3. Which categories contribute the most to delivered item sales?
WITH category_sales AS (
    SELECT p.category, ROUND(SUM(i.price), 2) AS sales_brl
    FROM items_clean i
    JOIN products_clean p ON p.product_id = i.product_id
    JOIN orders_clean o ON o.order_id = i.order_id
    WHERE o.status = 'delivered'
    GROUP BY p.category
)
SELECT category, sales_brl,
       ROUND(100.0 * sales_brl / SUM(sales_brl) OVER (), 2) AS share_pct,
       ROUND(100.0 * SUM(sales_brl) OVER (
           ORDER BY sales_brl DESC, category ROWS UNBOUNDED PRECEDING
       ) / SUM(sales_brl) OVER (), 2) AS cumulative_share_pct
FROM category_sales
ORDER BY sales_brl DESC, category
LIMIT 10;

-- 4a. Which customer states have the highest late delivery rates?
SELECT state, COUNT(*) AS deliveries_with_dates,
       ROUND(100.0 * AVG(1.0 * is_late), 2) AS late_pct
FROM orders_clean
WHERE status = 'delivered' AND is_late IS NOT NULL
GROUP BY state
ORDER BY late_pct DESC, state;

-- 4b. How do review scores differ between late and on-time deliveries?
SELECT delivery_status, COUNT(*) AS reviewed_orders, ROUND(AVG(review_score), 2) AS average_review
FROM orders_clean
WHERE status = 'delivered' AND is_late IS NOT NULL AND review_score IS NOT NULL
GROUP BY delivery_status
ORDER BY delivery_status;

-- 5a. How do amounts paid and review scores vary by payment type?
SELECT payment_type, COUNT(*) AS paid_orders, AVG(amount_paid) AS average_paid_brl,
       ROUND(AVG(review_score), 2) AS average_review
FROM orders_clean
WHERE status = 'delivered' AND amount_paid IS NOT NULL
GROUP BY payment_type
ORDER BY paid_orders DESC, payment_type;

-- 5b. How do amounts paid and review scores vary by maximum instalments?
WITH buckets AS (
    SELECT amount_paid, review_score,
           CASE WHEN max_instalments = 1 THEN '1'
                WHEN max_instalments BETWEEN 2 AND 3 THEN '2-3'
                WHEN max_instalments BETWEEN 4 AND 6 THEN '4-6'
                WHEN max_instalments >= 7 THEN '7+'
                ELSE 'Unknown' END AS instalment_bucket
    FROM orders_clean
    WHERE status = 'delivered' AND amount_paid IS NOT NULL
)
SELECT instalment_bucket, COUNT(*) AS paid_orders, AVG(amount_paid) AS average_paid_brl,
       ROUND(AVG(review_score), 2) AS average_review
FROM buckets
GROUP BY instalment_bucket
ORDER BY instalment_bucket;
