SELECT COUNT(*) AS row_count
FROM (
    SELECT
        o.id                    AS order_id,
        o.date                  AS order_date,

        c.id                    AS customer_id,
        c.name                  AS customer_name,
        c.contact               AS customer_contact,
        c.city                  AS customer_city,
        c.country               AS customer_country,

        e.employee_id           AS employee_id,
        e.first_name            AS employee_first_name,
        e.last_name             AS employee_last_name,

        sh.id                   AS shipper_id,
        sh.name                 AS shipper_name,

        od.id                   AS order_detail_id,
        od.quantity             AS quantity,

        p.id                    AS product_id,
        p.name                  AS product_name,
        p.unit                  AS product_unit,
        p.price                 AS product_price,

        cat.id                  AS category_id,
        cat.name                AS category_name,

        sup.id                  AS supplier_id,
        sup.name                AS supplier_name,
        sup.country             AS supplier_country
    FROM mydb.order_details od
    INNER JOIN mydb.orders o
        ON o.id = od.order_id
    INNER JOIN mydb.customers c
        ON c.id = o.customer_id
    INNER JOIN mydb.employees e
        ON e.employee_id = o.employee_id
    INNER JOIN mydb.shippers sh
        ON sh.id = o.shipper_id
    INNER JOIN mydb.products p
        ON p.id = od.product_id
    INNER JOIN mydb.categories cat
        ON cat.id = p.category_id
    INNER JOIN mydb.suppliers sup
        ON sup.id = p.supplier_id
) t;