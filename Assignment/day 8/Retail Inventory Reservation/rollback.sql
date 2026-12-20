CREATE TABLE Products
(
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(50),
    Stock INT,
    Price DECIMAL(10,2)
);

CREATE TABLE Orders
(
    OrderID INT PRIMARY KEY,
    CustomerName VARCHAR(50),
    OrderDate DATE
);

CREATE TABLE OrderDetails
(
    OrderLineID INT PRIMARY KEY,
    OrderID INT,
    ProductID INT,
    Quantity INT
);

INSERT INTO Products VALUES
(101, 'Laptop', 10, 50000),
(102, 'Mouse', 3, 500);

BEGIN TRY

    BEGIN TRAN;

    -- Reserve Laptop stock
    UPDATE Products
    SET Stock = Stock - 2
    WHERE ProductID = 101
    AND Stock >= 2;

    IF @@ROWCOUNT = 0
        THROW 50001, 'Insufficient Laptop stock', 1;

    -- Reserve Mouse stock
    UPDATE Products
    SET Stock = Stock - 5
    WHERE ProductID = 102
    AND Stock >= 5;

    IF @@ROWCOUNT = 0
        THROW 50002, 'Insufficient Mouse stock', 1;

    -- Insert order
    INSERT INTO Orders
    VALUES (1001, 'Ravi', GETDATE());

    -- Insert order lines
    INSERT INTO OrderDetails VALUES
    (1, 1001, 101, 2),
    (2, 1001, 102, 5);

    COMMIT TRAN;

    PRINT 'Order placed successfully';

END TRY

BEGIN CATCH

    IF XACT_STATE() <> 0
        ROLLBACK TRAN;

    PRINT 'Order failed';
    PRINT ERROR_MESSAGE();

END CATCH;