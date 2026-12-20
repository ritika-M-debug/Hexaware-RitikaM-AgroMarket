-- DATEADD() function 
SELECT DATEADD(DAY, 30, GETDATE()) AS future_date;

-- DATEDIFF() function
SELECT
    policy_id,
    DATEDIFF(
        DAY,
        start_date,
        GETDATE()
    ) AS policy_age_days
FROM policies;

-- CASE function 
SELECT
    policy_id,

    CASE
        WHEN DATEDIFF(DAY, start_date, GETDATE()) <= 365
            THEN 'New Policy'

        WHEN DATEDIFF(DAY, start_date, GETDATE()) <= 1825
            THEN 'Medium Age Policy'

        ELSE 'Old Policy'
    END AS policy_age_band

FROM policies;

-- String functions

SELECT
    policy_id,

    CONCAT(
        LEFT(
            CAST(policy_id AS VARCHAR(30)),
            3
        ),

        '*****',

        RIGHT(
            CAST(policy_id AS VARCHAR(30)),
            4
        )
    ) AS masked_policy_number

FROM policies;

-- Complete Query
SELECT
    policy_id,

    CONCAT(
        LEFT(CAST(policy_id AS VARCHAR(30)), 3),
        '*****',
        RIGHT(CAST(policy_id AS VARCHAR(30)), 4)
    ) AS masked_policy_number,

    start_date,

    DATEADD(DAY, 30, start_date) AS review_date,

    DATEDIFF(
        DAY,
        start_date,
        GETDATE()
    ) AS policy_age_days,

    CASE
        WHEN DATEDIFF(DAY, start_date, GETDATE()) <= 365
            THEN 'New Policy'

        WHEN DATEDIFF(DAY, start_date, GETDATE()) <= 1825
            THEN 'Medium Age Policy'

        ELSE 'Old Policy'
    END AS policy_age_band

FROM policies;
 