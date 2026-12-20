SELECT
    c.customer_id,

    UPPER(c.customer_name) AS customer_name,

    CONCAT(
        'Customer: ',
        c.customer_name,
        ' - City: ',
        c.city
    ) AS customer_details,

    o.order_id,

    o.order_date,

    DATEDIFF(
        DAY,
        o.order_date,
        GETDATE()
    ) AS days_since_order,

    FORMAT(
        o.order_date,
        'dd-MM-yyyy'
    ) AS formatted_date,

    ROUND(
        oi.quantity * oi.unit_price,
        2
    ) AS order_amount

FROM customers c

JOIN orders o
    ON c.customer_id = o.customer_id

JOIN order_items oi
    ON o.order_id = oi.order_id;