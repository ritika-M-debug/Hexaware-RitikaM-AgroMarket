CREATE PROCEDURE usp_PlaceOrder
(
    @CustomerID INT,
    @ProductID INT,
    @Quantity INT,
    @OrderNumber INT OUTPUT
)
AS
BEGIN
    SET NOCOUNT ON;

    BEGIN TRY

        BEGIN TRANSACTION;

        -- Validate quantity
        IF @Quantity <= 0
        BEGIN
            THROW 50001, 'Quantity must be greater than zero.', 1;
        END;

        -- Validate product and stock
        IF NOT EXISTS
        (
            SELECT 1
            FROM Products
            WHERE ProductID = @ProductID
              AND Stock >= @Quantity
        )
        BEGIN
            THROW 50002, 'Insufficient stock or invalid product.', 1;
        END;

        -- Insert order
        INSERT INTO Orders
        (CustomerID, OrderDate, Status)
        VALUES
        (@CustomerID, GETDATE(), 'Pending');

        -- Get generated order number
        SET @OrderNumber = SCOPE_IDENTITY();

        -- Insert order item
        INSERT INTO OrderItems
        (OrderID, ProductID, Quantity, UnitPrice)
        SELECT
            @OrderNumber,
            ProductID,
            @Quantity,
            SellingPrice
        FROM Products
        WHERE ProductID = @ProductID;

        -- Update stock
        UPDATE Products
        SET Stock = Stock - @Quantity
        WHERE ProductID = @ProductID;

        COMMIT TRANSACTION;

    END TRY

    BEGIN CATCH

        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;

        SET @OrderNumber = NULL;

        THROW;

    END CATCH
END;
GO

DECLARE @NewOrderID INT;

EXEC usp_PlaceOrder
    @CustomerID = 10,
    @ProductID = 101,
    @Quantity = 2,
    @OrderNumber = @NewOrderID OUTPUT;

SELECT @NewOrderID AS GeneratedOrderNumber;