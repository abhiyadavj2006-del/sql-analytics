-- Repeat-purchase rate
SELECT COUNT(DISTINCT customer_id) FILTER (WHERE order_count > 1)::float / COUNT(*) AS repeat_rate
FROM (SELECT customer_id, COUNT(*) AS order_count FROM orders GROUP BY 1) t;
