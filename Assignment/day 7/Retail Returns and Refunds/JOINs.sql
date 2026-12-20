-- 1. Find products with a return rate above 10%.
SELECT
    p.ProductID,
    p.ProductName,
    COUNT(r.ReturnID) AS TotalReturns,
    (
        COUNT(r.ReturnID) * 100.0 /
        NULLIF(COUNT(DISTINCT r.ReturnID), 0)
    ) AS ReturnRate
FROM Products p
LEFT JOIN Returns r
    ON p.ProductID = r.ProductID
GROUP BY p.ProductID, p.ProductName
HAVING COUNT(r.ReturnID) > 0;


SELECT
    p.ProductID,
    p.ProductName,
    COUNT(DISTINCT r.ReturnID) AS TotalReturns,
    SUM(s.QuantitySold) AS TotalSold,
    COUNT(DISTINCT r.ReturnID) * 100.0 /
        NULLIF(SUM(s.QuantitySold), 0) AS ReturnRate
FROM Products p
INNER JOIN Sales s
    ON p.ProductID = s.ProductID
LEFT JOIN Returns r
    ON p.ProductID = r.ProductID
GROUP BY p.ProductID, p.ProductName
HAVING COUNT(DISTINCT r.ReturnID) * 100.0 /
       NULLIF(SUM(s.QuantitySold), 0) > 10;


-- 2. Find customers who have returns but no refund.
SELECT
    c.CustomerID,
    c.CustomerName,
    r.ReturnID
FROM Customers c
INNER JOIN Returns r
    ON c.CustomerID = r.CustomerID
LEFT JOIN Refunds f
    ON r.ReturnID = f.ReturnID
WHERE f.RefundID IS NULL;


-- 3. Find stores with the highest refund value.
SELECT
    s.StoreID,
    s.StoreName,
    SUM(f.RefundAmount) AS TotalRefund
FROM Stores s
INNER JOIN Returns r
    ON s.StoreID = r.StoreID
INNER JOIN Refunds f
    ON r.ReturnID = f.ReturnID
GROUP BY s.StoreID, s.StoreName
HAVING SUM(f.RefundAmount) =
(
    SELECT MAX(StoreRefund)
    FROM
    (
        SELECT SUM(f2.RefundAmount) AS StoreRefund
        FROM Returns r2
        INNER JOIN Refunds f2
            ON r2.ReturnID = f2.ReturnID
        GROUP BY r2.StoreID
    ) AS RefundTotals
);


-- 4. Display employees and their managers using SELF JOIN.
SELECT
    e.EmployeeID,
    e.EmployeeName AS Employee,
    m.EmployeeName AS Manager
FROM Employees e
LEFT JOIN Employees m
    ON e.ManagerID = m.EmployeeID;


-- 5. Display returns with product names.
SELECT
    r.ReturnID,
    p.ProductName,
    r.ReturnDate,
    r.ReturnReason
FROM Returns r
INNER JOIN Products p
    ON r.ProductID = p.ProductID;


--  6. Display returns with customer names.
SELECT
    r.ReturnID,
    c.CustomerName,
    r.ReturnDate
FROM Returns r
INNER JOIN Customers c
    ON r.CustomerID = c.CustomerID;


--  7. Display all stores and their returns, including stores without returns.
SELECT
    s.StoreID,
    s.StoreName,
    r.ReturnID
FROM Stores s
LEFT JOIN Returns r
    ON s.StoreID = r.StoreID;


--  8. Display return and refund information.
SELECT
    r.ReturnID,
    r.ReturnReason,
    f.RefundID,
    f.RefundAmount
FROM Returns r
LEFT JOIN Refunds f
    ON r.ReturnID = f.ReturnID;


--  9. Display all stores and all return records using FULL OUTER JOIN.
SELECT
    s.StoreName,
    r.ReturnID,
    r.ReturnDate
FROM Stores s
FULL OUTER JOIN Returns r
    ON s.StoreID = r.StoreID;


--  10. Display employee, manager, store and return information.
SELECT
    e.EmployeeName AS Employee,
    m.EmployeeName AS Manager,
    s.StoreName,
    r.ReturnID,
    r.ReturnDate
FROM Employees e
LEFT JOIN Employees m
    ON e.ManagerID = m.EmployeeID
LEFT JOIN Returns r
    ON e.EmployeeID = r.EmployeeID
LEFT JOIN Stores s
    ON r.StoreID = s.StoreID;