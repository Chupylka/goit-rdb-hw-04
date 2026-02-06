SELECT
    c.name AS category_name,
    COUNT(*) AS rows_in_group,
    AVG(od.quantity) AS avg_quantity
FROM mydb.categories c
INNER JOIN mydb.products p
    ON p.category_id = c.id
INNER JOIN mydb.order_details od
    ON od.product_id = p.id
GROUP BY c.name
ORDER BY c.name;