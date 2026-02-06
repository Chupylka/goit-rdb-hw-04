SELECT AVG(quantity) AS average_quantity
FROM mydb.order_details
GROUP BY product_id
HAVING AVG(quantity) > 21;