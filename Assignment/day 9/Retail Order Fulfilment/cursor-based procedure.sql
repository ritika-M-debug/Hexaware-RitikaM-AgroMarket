--Cursor-based solution

CREATE PROCEDURE usp_OrderFollowUp_Cursor
AS
BEGIN

    SET NOCOUNT ON;

    DECLARE @OrderID INT;

    DECLARE OrderCursor CURSOR FOR

    SELECT OrderID
    FROM Orders
    WHERE Status = 'Pending'
      AND OrderDate < DATEADD(DAY, -3, GETDATE());

    OPEN OrderCursor;

    FETCH NEXT FROM OrderCursor INTO @OrderID;

    WHILE @@FETCH_STATUS = 0
    BEGIN

        INSERT INTO OrderFollowUp
        (OrderID, Remarks)
        VALUES
        (@OrderID, 'Order pending for more than three days');

        FETCH NEXT FROM OrderCursor INTO @OrderID;

    END;

    CLOSE OrderCursor;

    DEALLOCATE OrderCursor;

END;
GO

EXEC usp_OrderFollowUp_Cursor;

--Set-based solution

INSERT INTO OrderFollowUp
(OrderID, Remarks)
SELECT
    OrderID,
    'Order pending for more than three days'
FROM Orders
WHERE Status = 'Pending'
  AND OrderDate < DATEADD(DAY, -3, GETDATE());