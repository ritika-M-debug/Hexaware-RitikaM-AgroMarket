CREATE TABLE MonthlyProductSales
(
    ProductID INT,
    ProductName VARCHAR(50),
    SalesMonth DATE,
    Sales INT
);



INSERT INTO MonthlyProductSales VALUES
(1, 'Laptop', '2026-01-01', 100),
(1, 'Laptop', '2026-02-01', 150),
(1, 'Laptop', '2026-03-01', 120),
(2, 'Mobile', '2026-01-01', 200),
(2, 'Mobile', '2026-02-01', 250),
(2, 'Mobile', '2026-03-01', 300);



SELECT
    ProductID,
    ProductName,
    SalesMonth,
    Sales,

    LAG(Sales) OVER
    (
        PARTITION BY ProductID
        ORDER BY SalesMonth
    ) AS PreviousMonthSales,

    LEAD(Sales) OVER
    (
        PARTITION BY ProductID
        ORDER BY SalesMonth
    ) AS NextMonthSales,

    Sales - LAG(Sales) OVER
    (
        PARTITION BY ProductID
        ORDER BY SalesMonth
    ) AS MonthOnMonthChange

FROM MonthlyProductSales

ORDER BY ProductID, SalesMonth;