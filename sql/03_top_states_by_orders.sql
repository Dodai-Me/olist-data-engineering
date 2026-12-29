-- Q3: Top 10 customer states by number of orders

SELECT c.customer_state, COUNT(*) AS total_orders
FROM customers c 
JOIN orders o ON c.customer_id = o.customer_id
GROUP BY c.customer_state
ORDER BY total_orders DESC LIMIT 10;
