-- 1. Find customers who have returned products using IN.
SELECT
    CustomerID,
    CustomerName
FROM Customers
WHERE CustomerID IN
(
    SELECT CustomerID
    FROM Returns
);

-- 2. Find customers who have never returned products using NOT IN.
SELECT
    CustomerID,
    CustomerName
FROM Customers
WHERE CustomerID NOT IN
(
    SELECT CustomerID
    FROM Returns
);

-- 3. Correct the NULL problem using NOT EXISTS.
SELECT
    c.CustomerID,
    c.CustomerName
FROM Customers c
WHERE NOT EXISTS
(
    SELECT 1
    FROM Returns r
    WHERE r.CustomerID = c.CustomerID
);