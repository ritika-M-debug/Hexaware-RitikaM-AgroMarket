-- SUM() function
 SELECT
    SUM(data_used) AS total_data_used
FROM call_records;

-- AVG() function
 SELECT
    AVG(data_used) AS average_data_used
FROM call_records;

-- Check usage subscriber-wise 
SELECT
    subscriber_id,

    COUNT(*) AS total_records,

    COUNT(data_used) AS records_with_usage,

    SUM(data_used) AS total_data_used,

    AVG(data_used) AS average_data_used

FROM call_records

GROUP BY subscriber_id;