INSERT INTO Category VALUES
(1, 'Electronics'),
(2, 'Accessories'),
(3, 'Furniture'),
(4, 'Clothing'),
(5, 'Books'),
(6, 'Sports'),
(7, 'Kitchen'),
(8, 'Beauty'),
(9, 'Toys'),
(10, 'Stationery');

INSERT INTO Warehouse VALUES
(1, 'Chennai'),
(2, 'Coimbatore'),
(3, 'Bangalore'),
(4, 'Mumbai'),
(5, 'Delhi'),
(6, 'Hyderabad'),
(7, 'Pune'),
(8, 'Kochi'),
(9, 'Salem'),
(10, 'Madurai');

INSERT INTO Product VALUES
('P101', 'Laptop', 1, 1),
('P102', 'Mouse', 2, 2),
('P103', 'Keyboard', 2, 3),
('P104', 'Table', 3, 4),
('P105', 'Shirt', 4, 5),
('P106', 'Notebook', 5, 6),
('P107', 'Football', 6, 7),
('P108', 'Mixer', 7, 8),
('P109', 'Face Cream', 8, 9),
('P110', 'Toy Car', 9, 10);


INSERT INTO Inventory
(SKU, WarehouseID, Quantity, ReorderLevel)
VALUES
('P101', 1, 20, 5),
('P102', 2, 50, 10),
('P103', 3, 30, 8),
('P104', 4, 15, 4),
('P105', 5, 40, 10),
('P106', 6, 100, 20),
('P107', 7, 25, 5),
('P108', 8, 12, 3),
('P109', 9, 35, 7),
('P110', 10, 60, 15);

-- Duplicate primary key
INSERT INTO Category
VALUES (1, 'New Electronics');

-- Missing parent record 
INSERT INTO Product
VALUES ('P111', 'Monitor', 99, 1);

-- Negative quantity 
INSERT INTO Inventory
VALUES ('P101', 2, -10, 5);

-- NULL in mandatory column
 INSERT INTO Supplier
VALUES (11, NULL, '9876543220');