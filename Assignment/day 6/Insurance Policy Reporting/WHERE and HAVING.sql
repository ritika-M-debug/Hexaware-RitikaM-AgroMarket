-- Find customers having more than one active insurance policy

 SELECT
    customer_id,
    COUNT(policy_id) AS total_policies

FROM policies

WHERE status = 'Active'

GROUP BY customer_id

HAVING COUNT(policy_id) > 1;

-- WHERE
 WHERE status = 'Active'
 
 -- GROUP BY 
 GROUP BY customer_id
 
 -- HAVING
 HAVING COUNT(policy_id) > 1