-- 1. Find products whose return count is greater than the average return count per product.
SELECT
    p.ProductID,
    p.ProductName
FROM Products p
WHERE
(
    SELECT COUNT(*)
    FROM Returns r
    WHERE r.ProductID = p.ProductID
) >
(
    SELECT AVG(ReturnCount)
    FROM
    (
        SELECT
            COUNT(*) AS ReturnCount
        FROM Returns
        GROUP BY ProductID
    ) AS ProductReturns
);

--  2. Find stores whose total refunds are greater than the average refund amount of all stores.
SELECT
    s.StoreID,
    s.StoreName
FROM Stores s
WHERE
(
    SELECT COALESCE(SUM(f.RefundAmount), 0)
    FROM Returns r
    INNER JOIN Refunds f
        ON r.ReturnID = f.ReturnID
    WHERE r.StoreID = s.StoreID
) >
(
    SELECT AVG(StoreTotal)
    FROM
    (
        SELECT
            SUM(f2.RefundAmount) AS StoreTotal
        FROM Returns r2
        INNER JOIN Refunds f2
            ON r2.ReturnID = f2.ReturnID
        GROUP BY r2.StoreID
    ) AS StoreRefunds
);
