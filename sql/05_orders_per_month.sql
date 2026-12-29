-- Q5: Orders placed per month

SELECT DATE_TRUNC('month', order_purchase_timestamp)::DATE AS order_month, COUNT(*) AS total
FROM orders
GROUP BY order_month
ORDER BY order_month ASC;