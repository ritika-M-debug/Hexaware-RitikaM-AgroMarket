-- Find policies expiring in the next 30 days.
 
 SELECT
    policy_id,
    customer_id,
    product_id,
    start_date,
    end_date,
    status
FROM policies
WHERE end_date >= CAST(GETDATE() AS DATE)
  AND end_date < DATEADD(
        DAY,
        30,
        CAST(GETDATE() AS DATE)
      )
  AND status = 'Active';
  
  -- Calculate premium collected per product.
  
  SELECT
    pr.product_id,
    pr.product_name,
    SUM(p.premium) AS total_premium
FROM products pr
JOIN policies p
    ON pr.product_id = p.product_id
WHERE p.status = 'Active'
GROUP BY
    pr.product_id,
    pr.product_name
ORDER BY total_premium DESC;

-- Find customers with more than one active policy.

 SELECT
    c.customer_id,
    c.customer_name,
    COUNT(p.policy_id) AS active_policy_count
FROM customers c
JOIN policies p
    ON c.customer_id = p.customer_id
WHERE p.status = 'Active'
GROUP BY
    c.customer_id,
    c.customer_name
HAVING COUNT(p.policy_id) > 1;
  
  -- Calculate claim ratio per product.
  
  SELECT
    pr.product_id,
    pr.product_name,

    SUM(p.premium) AS total_premium,

    SUM(ISNULL(c.claim_amount, 0)) AS total_claims,

    ROUND(
        SUM(ISNULL(c.claim_amount, 0)) * 100.0 /
        NULLIF(SUM(p.premium), 0),
        2
    ) AS claim_ratio_percentage

FROM products pr

JOIN policies p
    ON pr.product_id = p.product_id

LEFT JOIN claims c
    ON p.policy_id = c.policy_id

GROUP BY
    pr.product_id,
    pr.product_name;
    
-- Find policies without claims.
 
 SELECT
    p.policy_id,
    p.customer_id,
    p.product_id,
    p.premium,
    p.status
FROM policies p
LEFT JOIN claims c
    ON p.policy_id = c.policy_id
WHERE c.claim_id IS NULL;

-- Calculate average premium by age band.\
 
 SELECT
    CASE
        WHEN DATEDIFF(YEAR, c.date_of_birth, GETDATE()) < 30
            THEN 'Below 30'

        WHEN DATEDIFF(YEAR, c.date_of_birth, GETDATE()) <= 50
            THEN '30 - 50'

        ELSE 'Above 50'
    END AS age_band,

    ROUND(AVG(p.premium), 2) AS average_premium

FROM customers c

JOIN policies p
    ON c.customer_id = p.customer_id

GROUP BY
    CASE
        WHEN DATEDIFF(YEAR, c.date_of_birth, GETDATE()) < 30
            THEN 'Below 30'

        WHEN DATEDIFF(YEAR, c.date_of_birth, GETDATE()) <= 50
            THEN '30 - 50'

        ELSE 'Above 50'
    END;
    
    --  Find monthly new policies.
    
    SELECT
    YEAR(start_date) AS policy_year,
    MONTH(start_date) AS policy_month,

    COUNT(policy_id) AS new_policies

FROM policies

GROUP BY
    YEAR(start_date),
    MONTH(start_date)

ORDER BY
    policy_year,
    policy_month;
    
-- Find the top 5 agents by premium.
 
--  SELECT TOP 5
--     a.agent_id,
--     a.agent_name,

--     SUM(p.premium) AS total_premium

-- FROM agents a

-- JOIN policies p
--     ON a.agent_id = p.agent_id

-- GROUP BY
--     a.agent_id,
--     a.agent_name

-- ORDER BY
--     total_premium DESC;

SELECT 
    a.agent_id,
    a.agent_name,

    SUM(p.premium) AS total_premium

FROM agents a

JOIN policies p
    ON a.agent_id = p.agent_id

GROUP BY
    a.agent_id,
    a.agent_name

ORDER BY
    total_premium DESC
    limit 5;