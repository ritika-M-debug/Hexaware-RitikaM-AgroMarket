-- View before update
SELECT * FROM Supplier WHERE SupplierID = 1;
-- Update
UPDATE Supplier
SET Phone = '9999999999'
WHERE SupplierID = 1;
-- View after update
SELECT * FROM Supplier WHERE SupplierID = 1;
-- View discontinued SKU before deletion
SELECT * FROM Product WHERE SKU = 'P110';
-- Delete discontinued SKU
DELETE FROM Product WHERE SKU = 'P110';
-- View after deletion: no matching row should remain
SELECT * FROM Product WHERE SKU = 'P110';