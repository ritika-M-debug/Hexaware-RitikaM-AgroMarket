CREATE TABLE TestRecords (
 ID INT auto_increment PRIMARY KEY,
 Name VARCHAR(50)
);
INSERT INTO TestRecords (Name)
VALUES ('Ravi'), ('Priya'), ('Arjun');
SELECT * FROM TestRecords;
-- DELETE: selected rows can be removed; identity is not reset.
start TRANSACTION;
DELETE FROM TestRecords WHERE ID = 2;
ROLLBACK;
-- TRUNCATE: all rows removed; identity is reset.
start TRANSACTION;
TRUNCATE TABLE TestRecords;
ROLLBACK;
-- DROP: removes table structure and data.
start TRANSACTION;
DROP TABLE TestRecords;
ROLLBACK;