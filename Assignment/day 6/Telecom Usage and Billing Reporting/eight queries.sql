-- Calculate total call minutes per plan.
 SELECT
    p.plan_id,
    p.plan_name,

    ROUND(
        SUM(cr.call_duration) / 60.0,
        2
    ) AS total_call_minutes

FROM plans p

JOIN subscribers s
    ON p.plan_id = s.plan_id

JOIN call_records cr
    ON s.subscriber_id = cr.subscriber_id

GROUP BY
    p.plan_id,
    p.plan_name

ORDER BY total_call_minutes DESC;

-- Find subscribers exceeding their data limit.
 SELECT
    s.subscriber_id,
    s.subscriber_name,
    p.plan_name,
    p.data_limit,

    SUM(cr.data_used) AS total_data_used

FROM subscribers s

JOIN plans p
    ON s.plan_id = p.plan_id

JOIN call_records cr
    ON s.subscriber_id = cr.subscriber_id

GROUP BY
    s.subscriber_id,
    s.subscriber_name,
    p.plan_name,
    p.data_limit

HAVING SUM(cr.data_used) > p.data_limit;

-- Calculate month-wise revenue.
 SELECT
    YEAR(invoice_date) AS revenue_year,
    MONTH(invoice_date) AS revenue_month,

    SUM(amount) AS monthly_revenue

FROM invoices

GROUP BY
    YEAR(invoice_date),
    MONTH(invoice_date)

ORDER BY
    revenue_year,
    revenue_month;
    
--  Find invoices overdue by more than 15 days.
SELECT
    invoice_id,
    subscriber_id,
    invoice_date,
    due_date,
    amount,
    DATEDIFF(
        DAY,
        due_date,
        CAST(GETDATE() AS DATE)
    ) AS overdue_days

FROM invoices

WHERE payment_status = 'Unpaid'
  AND due_date < DATEADD(
        DAY,
        -15,
        CAST(GETDATE() AS DATE)
      )

ORDER BY overdue_days DESC;

-- Find subscribers with no usage.
 SELECT
    s.subscriber_id,
    s.subscriber_name,
    s.circle,
    s.plan_id

FROM subscribers s

LEFT JOIN call_records cr
    ON s.subscriber_id = cr.subscriber_id

WHERE cr.call_id IS NULL;

-- Calculate Average Revenue Per User (ARPU) by circle.
SELECT
    s.circle,

    SUM(ISNULL(i.amount, 0)) AS total_revenue,

    COUNT(DISTINCT s.subscriber_id) AS total_subscribers,

    ROUND(
        SUM(ISNULL(i.amount, 0)) * 1.0 /
        NULLIF(COUNT(DISTINCT s.subscriber_id), 0),
        2
    ) AS ARPU

FROM subscribers s

LEFT JOIN invoices i
    ON s.subscriber_id = i.subscriber_id

GROUP BY s.circle

ORDER BY ARPU DESC;

--  Find plan popularity.
SELECT
    p.plan_id,
    p.plan_name,

    COUNT(s.subscriber_id) AS total_subscribers

FROM plans p

LEFT JOIN subscribers s
    ON p.plan_id = s.plan_id

GROUP BY
    p.plan_id,
    p.plan_name

ORDER BY total_subscribers DESC;

-- Find the top 10 data consumers.
SELECT TOP 10
    s.subscriber_id,
    s.subscriber_name,

    SUM(cr.data_used) AS total_data_used

FROM subscribers s

JOIN call_records cr
    ON s.subscriber_id = cr.subscriber_id

GROUP BY
    s.subscriber_id,
    s.subscriber_name

ORDER BY total_data_used DESC;