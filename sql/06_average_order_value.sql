-- Q6: Average order value

SELECT AVG(total_price) AS avg_items
FROM (
	SELECT o.order_id, SUM(oi.price) AS total_price
	FROM orders o
	JOIN order_items oi ON o.order_id = oi.order_id
	WHERE o.order_status = 'delivered'
	GROUP BY o.order_id
) AS per_order;
