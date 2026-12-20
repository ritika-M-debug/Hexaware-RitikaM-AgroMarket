-- 1. Find customers who have shipments using a subquery.
 SELECT *
FROM Customers
WHERE CustomerID IN
(
    SELECT CustomerID
    FROM Shipments
);
-- Equivalent JOIN query:
SELECT DISTINCT
    c.CustomerID,
    c.CustomerName
FROM Customers c
INNER JOIN Shipments s
    ON c.CustomerID = s.CustomerID;
    
-- 2. Find carriers with shipments using EXISTS.
SELECT *
FROM Carriers c
WHERE EXISTS
(
    SELECT 1
    FROM Shipments s
    WHERE s.CarrierID = c.CarrierID
);

-- Equivalent JOIN query:
SELECT DISTINCT
    c.CarrierID,
    c.CarrierName
FROM Carriers c
INNER JOIN Shipments s
    ON c.CarrierID = s.CarrierID;
    
