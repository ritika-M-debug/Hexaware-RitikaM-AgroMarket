ALTER TABLE Account
ADD OpenedDate DATE NOT NULL DEFAULT (CURRENT_DATE);
-- ADD OpenedDate DATE NOT NULL DEFAULT GETDATE(); in microsoft

INSERT INTO Customer (CustomerName, Address) VALUES
('Ravi','Chennai'), ('Priya','Coimbatore'), ('Arjun','Madurai');
INSERT INTO Branch (BranchName) VALUES ('Chennai'), ('Coimbatore');
INSERT INTO RelationshipManager (ManagerName, BranchID) VALUES
('Kumar',1), ('Arun',2);
INSERT INTO Account
(AccountNo,CustomerID,BranchID,ManagerID,AccountType,Balance,OpenedDate)
VALUES
('1001',1,1,1,'Savings',50000,'2026-10-10'),
('1002',2,2,2,'Current',75000,'2026-11-15'),
('1003',3,1,1,'Savings',20000,'2026-12-05');
-- UPDATE
UPDATE Account SET Balance = 60000 WHERE AccountNo = '1001';
-- DELETE
DELETE FROM Account WHERE AccountNo = '1003';
-- AND: both conditions must be true
SELECT * FROM Account
WHERE AccountType = 'Savings' AND Balance > 30000;

-- OR: at least one condition must be true
SELECT * FROM Account
WHERE AccountType = 'Savings' OR AccountType = 'Current';
-- IN: value matches one item in a list
SELECT * FROM Account WHERE BranchID IN (1, 2);
-- BETWEEN: inclusive range
SELECT * FROM Account WHERE Balance BETWEEN 20000 AND 80000;
