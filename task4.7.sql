SELECT AVG(quantity) AS avg_quantity
FROM mydb.order_details
GROUP BY product_id
HAVING AVG(quantity) > 21
ORDER BY avg_quantity DESC;