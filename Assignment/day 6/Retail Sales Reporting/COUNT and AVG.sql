SELECT COUNT(*) AS total_records
FROM orders;

SELECT COUNT(payment_amount) AS paid_records
FROM orders;

SELECT AVG(payment_amount) AS average_payment
FROM orders;