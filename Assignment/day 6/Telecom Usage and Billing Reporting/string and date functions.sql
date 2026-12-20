-- Format invoice numbers using string functions 
SELECT
    invoice_id,

    CONCAT(
        'INV-',
        RIGHT(
            CONCAT('000000', CAST(invoice_id AS VARCHAR(20))),
            6
        )
    ) AS formatted_invoice_number

FROM invoices;

--  Calculate invoice due-date status using CASE
SELECT
    invoice_id,
    subscriber_id,
    amount,
    due_date,

    CASE
        WHEN payment_status = 'Paid'
            THEN 'Paid'

        WHEN due_date < CAST(GETDATE() AS DATE)
            THEN 'Overdue'

        ELSE 'Pending'
    END AS due_date_status

FROM invoices;

-- Complete query combining string and date functions
SELECT
    CONCAT(
        'INV-',
        RIGHT(
            CONCAT('000000', CAST(invoice_id AS VARCHAR(20))),
            6
        )
    ) AS invoice_number,

    subscriber_id,

    amount,

    FORMAT(
        due_date,
        'dd-MM-yyyy'
    ) AS formatted_due_date,

    DATEDIFF(
        DAY,
        due_date,
        CAST(GETDATE() AS DATE)
    ) AS days_difference,

    CASE
        WHEN payment_status = 'Paid'
            THEN 'Paid'

        WHEN due_date < CAST(GETDATE() AS DATE)
            THEN 'Overdue'

        ELSE 'Pending'
    END AS due_date_status

FROM invoices;

