CREATE TABLE ProductSales
(
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(50),
    Category VARCHAR(50),
    TotalSales INT
);


INSERT INTO ProductSales VALUES
(1, 'Laptop', 'Electronics', 100),
(2, 'Mobile', 'Electronics', 150),
(3, 'Tablet', 'Electronics', 80),
(4, 'Camera', 'Electronics', 60),
(5, 'Shirt', 'Clothing', 200),
(6, 'Jeans', 'Clothing', 150),
(7, 'Shoes', 'Clothing', 100),
(8, 'Cap', 'Clothing', 50);


WITH RankedProducts AS
(
    SELECT
        ProductID,
        ProductName,
        Category,
        TotalSales,

        ROW_NUMBER() OVER
        (
            PARTITION BY Category
            ORDER BY TotalSales DESC
        ) AS ProductRank

    FROM ProductSales
)

SELECT *
FROM RankedProducts
WHERE ProductRank <= 3
ORDER BY Category, ProductRank;