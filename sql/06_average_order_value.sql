-- Q6: Average order value for delivered orders (price only, freight excluded)

SELECT ROUND(AVG(total_price), 2) AS avg_order_value
FROM (
	SELECT o.order_id, SUM(oi.price) AS total_price
	FROM orders o
	JOIN order_items oi ON o.order_id = oi.order_id
	WHERE o.order_status = 'delivered'
	GROUP BY o.order_id
) AS per_order;
