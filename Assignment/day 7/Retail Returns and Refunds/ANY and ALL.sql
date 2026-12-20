-- 1. Find stores whose refund amount is greater than at least one other store in the same region using ANY.
SELECT
    s.StoreID,
    s.StoreName,
    s.Region,
    SUM(f.RefundAmount) AS TotalRefund
FROM Stores s
INNER JOIN Returns r
    ON s.StoreID = r.StoreID
INNER JOIN Refunds f
    ON r.ReturnID = f.ReturnID
GROUP BY s.StoreID, s.StoreName, s.Region
HAVING SUM(f.RefundAmount) > ANY
(
    SELECT SUM(f2.RefundAmount)
    FROM Stores s2
    INNER JOIN Returns r2
        ON s2.StoreID = r2.StoreID
    INNER JOIN Refunds f2
        ON r2.ReturnID = f2.ReturnID
    WHERE s2.Region = s.Region
      AND s2.StoreID <> s.StoreID
    GROUP BY s2.StoreID
);


--  2. Find stores whose refund amount is greater than every other store in the same region using ALL.
SELECT
    s.StoreID,
    s.StoreName,
    s.Region,
    SUM(f.RefundAmount) AS TotalRefund
FROM Stores s
INNER JOIN Returns r
    ON s.StoreID = r.StoreID
INNER JOIN Refunds f
    ON r.ReturnID = f.ReturnID
GROUP BY s.StoreID, s.StoreName, s.Region
HAVING SUM(f.RefundAmount) > ALL
(
    SELECT SUM(f2.RefundAmount)
    FROM Stores s2
    INNER JOIN Returns r2
        ON s2.StoreID = r2.StoreID
    INNER JOIN Refunds f2
        ON r2.ReturnID = f2.ReturnID
    WHERE s2.Region = s.Region
      AND s2.StoreID <> s.StoreID
    GROUP BY s2.StoreID
);

