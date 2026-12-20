SELECT
    h.HubID,
    h.HubName,
    (
        SELECT MAX(s.ShippingCost)
        FROM Shipments s
        WHERE s.OriginHubID = h.HubID
          AND s.ShippingCost <
          (
              SELECT MAX(s2.ShippingCost)
              FROM Shipments s2
              WHERE s2.OriginHubID = h.HubID
          )
    ) AS SecondHighestShippingCost
FROM Hubs h;