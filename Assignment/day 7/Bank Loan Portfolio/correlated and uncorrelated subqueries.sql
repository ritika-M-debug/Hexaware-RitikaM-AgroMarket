-- 1. Using an uncorrelated subquery
SELECT
    c.CustomerID,
    c.CustomerName,
    SUM(l.LoanAmount) AS TotalExposure
FROM Customers c
INNER JOIN Loans l
    ON c.CustomerID = l.CustomerID
GROUP BY c.CustomerID, c.CustomerName
HAVING SUM(l.LoanAmount) >
(
    SELECT AVG(BranchTotal)
    FROM
    (
        SELECT SUM(LoanAmount) AS BranchTotal
        FROM Loans
        GROUP BY BranchID
    ) AS BranchAmounts
);


--  2. Using a correlated subquery
SELECT
    c.CustomerID,
    c.CustomerName,
    SUM(l.LoanAmount) AS TotalExposure
FROM Customers c
INNER JOIN Loans l
    ON c.CustomerID = l.CustomerID
GROUP BY c.CustomerID, c.CustomerName
HAVING SUM(l.LoanAmount) >
(
    SELECT AVG(CustomerTotal)
    FROM
    (
        SELECT SUM(l2.LoanAmount) AS CustomerTotal
        FROM Loans l2
        WHERE l2.BranchID = l.BranchID
        GROUP BY l2.CustomerID
    ) AS BranchCustomerTotals
    );