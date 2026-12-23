CREATE DATABASE RetailDB;
GO

USE RetailDB;
GO

CREATE TABLE Products
(
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100),
    CostPrice DECIMAL(10,2),
    SellingPrice DECIMAL(10,2),
    Stock INT,
    SupplierID INT
);

CREATE TABLE Orders
(
    OrderID INT IDENTITY(1,1) PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE,
    Status VARCHAR(30)
);

CREATE TABLE OrderItems
(
    OrderItemID INT IDENTITY(1,1) PRIMARY KEY,
    OrderID INT FOREIGN KEY REFERENCES Orders(OrderID),
    ProductID INT FOREIGN KEY REFERENCES Products(ProductID),
    Quantity INT,
    UnitPrice DECIMAL(10,2)
);

CREATE TABLE OrderFollowUp
(
    FollowUpID INT IDENTITY(1,1) PRIMARY KEY,
    OrderID INT,
    FollowUpDate DATETIME DEFAULT GETDATE(),
    Remarks VARCHAR(200)
);

INSERT INTO Products
VALUES
(101, 'Laptop', 35000, 45000, 10, 1),
(102, 'Mouse', 300, 500, 3, 2),
(103, 'Keyboard', 700, 1000, 15, 3),
(104, 'Monitor', 8000, 12000, 2, 4);

INSERT INTO Orders (CustomerID, OrderDate, Status)
VALUES
(1, '2026-12-15', 'Pending'),
(2, '2026-12-20', 'Pending'),
(3, '2026-12-21', 'Completed');

--Create vw_order_summary

CREATE VIEW vw_order_summary
AS
SELECT
    ProductID,
    ProductName,
    SellingPrice,
    Stock
FROM Products;
GO

SELECT * FROM vw_order_summary;

--Create vw_low_stock

CREATE VIEW vw_low_stock
AS
SELECT
    ProductID,
    ProductName,
    Stock
FROM Products
WHERE Stock < 5;
GO

SELECT * FROM vw_low_stock;

--Updatable view with WITH CHECK OPTION

CREATE VIEW vw_available_products
AS
SELECT
    ProductID,
    ProductName,
    SellingPrice,
    Stock
FROM Products
WHERE Stock >= 5
WITH CHECK OPTION;
GO

SELECT * FROM vw_available_products;

UPDATE vw_available_products
SET Stock = 10
WHERE ProductID = 102;

UPDATE vw_available_products
SET Stock = 2
WHERE ProductID = 101;









