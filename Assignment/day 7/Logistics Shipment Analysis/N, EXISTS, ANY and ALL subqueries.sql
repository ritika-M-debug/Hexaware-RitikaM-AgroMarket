-- 1. Find customers who shipped to every hub using IN.
SELECT CustomerID, CustomerName
FROM Customers
WHERE CustomerID IN
(
    SELECT s.CustomerID
    FROM Shipments s
    GROUP BY s.CustomerID
    HAVING COUNT(DISTINCT s.DestinationHubID) =
           (SELECT COUNT(*) FROM Hubs)
);

-- 2. Find customers who have at least one shipment using EXISTS
SELECT
    c.CustomerID,
    c.CustomerName
FROM Customers c
WHERE EXISTS
(
    SELECT 1
    FROM Shipments s
    WHERE s.CustomerID = c.CustomerID
);

--  3. Find carriers whose average shipping delay is greater than at least one carrier's average delay using ANY.
SELECT
    c.CarrierID,
    c.CarrierName,
    AVG(
        CAST(
            DATEDIFF(
                DAY,
                s.ExpectedDeliveryDate,
                s.ActualDeliveryDate
            ) AS DECIMAL(10,2)
        )
    ) AS AverageDelay
FROM Carriers c
INNER JOIN Shipments s
    ON c.CarrierID = s.CarrierID
WHERE s.ActualDeliveryDate IS NOT NULL
GROUP BY c.CarrierID, c.CarrierName
HAVING AVG(
    CAST(
        DATEDIFF(
            DAY,
            s.ExpectedDeliveryDate,
            s.ActualDeliveryDate
        ) AS DECIMAL(10,2)
    )
) > ANY
(
    SELECT AVG(
        CAST(
            DATEDIFF(
                DAY,
                ExpectedDeliveryDate,
                ActualDeliveryDate
            ) AS DECIMAL(10,2)
        )
    )
    FROM Shipments
    WHERE ActualDeliveryDate IS NOT NULL
    GROUP BY CarrierID
);

--  4. Find carriers whose average delay is greater than every carrier's average delay using ALL.
SELECT
    c.CarrierID,
    c.CarrierName
FROM Carriers c
INNER JOIN Shipments s
    ON c.CarrierID = s.CarrierID
WHERE s.ActualDeliveryDate IS NOT NULL
GROUP BY c.CarrierID, c.CarrierName
HAVING AVG(
    CAST(
        DATEDIFF(
            DAY,
            s.ExpectedDeliveryDate,
            s.ActualDeliveryDate
        ) AS DECIMAL(10,2)
    )
) > ALL
(
    SELECT AVG(
        CAST(
            DATEDIFF(
                DAY,
                ExpectedDeliveryDate,
                ActualDeliveryDate
            ) AS DECIMAL(10,2)
        )
    )
    FROM Shipments
    WHERE ActualDeliveryDate IS NOT NULL
    GROUP BY CarrierID
);



















