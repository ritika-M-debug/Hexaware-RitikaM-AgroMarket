--Scalar function

CREATE FUNCTION fn_OrderTotalWithTax
(
    @OrderID INT
)
RETURNS DECIMAL(12,2)
AS
BEGIN

    DECLARE @Total DECIMAL(12,2);

    SELECT
        @Total = SUM(Quantity * UnitPrice) * 1.18
    FROM OrderItems
    WHERE OrderID = @OrderID;

    RETURN ISNULL(@Total, 0);

END;
GO

SELECT dbo.fn_OrderTotalWithTax(1) AS TotalWithTax;

--Inline table-valued function

CREATE FUNCTION fn_CustomerOrders
(
    @CustomerID INT
)
RETURNS TABLE
AS
RETURN
(
    SELECT
        OrderID,
        CustomerID,
        OrderDate,
        Status
    FROM Orders
    WHERE CustomerID = @CustomerID
);
GO

SELECT * FROM dbo.fn_CustomerOrders(1);