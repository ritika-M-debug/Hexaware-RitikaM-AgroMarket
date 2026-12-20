CREATE TABLE CategoryProducts
(
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(50),
    Category VARCHAR(50),
    Stock INT
);


INSERT INTO CategoryProducts VALUES
(1, 'Laptop', 'Electronics', 10),
(2, 'Mobile', 'Electronics', 20),
(3, 'Tablet', 'Electronics', 30),
(4, 'Shirt', 'Clothing', 15),
(5, 'Jeans', 'Clothing', 25);


SELECT
    ProductID,
    ProductName,
    Category,
    Stock

FROM CategoryProducts P

WHERE Stock <
(
    SELECT AVG(Stock)

    FROM CategoryProducts C

    WHERE C.Category = P.Category
);