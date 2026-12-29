-- Q2: Total revenue from delivered orders only
-- Without freight_value because it is a shipping cost and not a product revenue

SELECT SUM(oi.price) AS revenue
FROM  orders o 
JOIN  order_items oi ON  o.order_id = oi.order_id 
WHERE o.order_status = 'delivered';