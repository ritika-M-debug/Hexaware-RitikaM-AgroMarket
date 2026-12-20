-- 1. Find shipments delayed by more than two days with carrier names.
SELECT
    s.ShipmentID,
    c.CarrierName,
    s.ExpectedDeliveryDate,
    s.ActualDeliveryDate,
    DATEDIFF(
        DAY,
        s.ExpectedDeliveryDate,
        s.ActualDeliveryDate
    ) AS DelayDays
FROM Shipments s
INNER JOIN Carriers c
    ON s.CarrierID = c.CarrierID
WHERE s.ActualDeliveryDate >
      DATEADD(DAY, 2, s.ExpectedDeliveryDate);
      
-- 2. Find hubs with no outbound shipments.
SELECT
    h.HubID,
    h.HubName
FROM Hubs h
LEFT JOIN Shipments s
    ON h.HubID = s.OriginHubID
WHERE s.ShipmentID IS NULL;

--  3. Display employees and their supervisors
SELECT
    e.EmployeeID,
    e.EmployeeName AS Employee,
    m.EmployeeName AS Supervisor
FROM Employees e
LEFT JOIN Employees m
    ON e.SupervisorID = m.EmployeeID;
    
--  4. Display shipment details with customer names.
SELECT
    s.ShipmentID,
    cu.CustomerName,
    s.ShipmentDate,
    s.ShippingCost
FROM Shipments s
INNER JOIN Customers cu
    ON s.CustomerID = cu.CustomerID;

-- 5. Display all shipments with their carrier names, including shipments without a carrier.
SELECT
    s.ShipmentID,
    c.CarrierName
FROM Shipments s
LEFT JOIN Carriers c
    ON s.CarrierID = c.CarrierID;
    
--  6. Display all hubs and their outbound shipments, including hubs without shipments.
SELECT
    h.HubName,
    s.ShipmentID
FROM Hubs h
LEFT JOIN Shipments s
    ON h.HubID = s.OriginHubID;
    
-- 7. Find shipments with their origin and destination hub names.
SELECT
    s.ShipmentID,
    origin.HubName AS OriginHub,
    destination.HubName AS DestinationHub
FROM Shipments s
INNER JOIN Hubs origin
    ON s.OriginHubID = origin.HubID
INNER JOIN Hubs destination
    ON s.DestinationHubID = destination.HubID;

-- 8. Display all customers and their shipments, including customers who have never shipped anything.
SELECT
    cu.CustomerID,
    cu.CustomerName,
    s.ShipmentID
FROM Customers cu
LEFT JOIN Shipments s
    ON cu.CustomerID = s.CustomerID;
    
-- 9. Display all hubs and all shipments using FULL OUTER JOIN.
 SELECT
    h.HubName,
    s.ShipmentID,
    s.OriginHubID
FROM Hubs h
FULL OUTER JOIN Shipments s
    ON h.HubID = s.OriginHubID;
    
-- 10. Find shipments handled by each carrier with their delivery event details.
 SELECT
    s.ShipmentID,
    c.CarrierName,
    d.EventDescription,
    d.EventDate
FROM Shipments s
INNER JOIN Carriers c
    ON s.CarrierID = c.CarrierID
LEFT JOIN DeliveryEvents d
    ON s.ShipmentID = d.ShipmentID;
    
    










 
    
    