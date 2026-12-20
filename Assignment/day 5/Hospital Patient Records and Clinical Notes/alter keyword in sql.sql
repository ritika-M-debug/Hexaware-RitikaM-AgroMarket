-- Add a column
ALTER TABLE Patient
ADD insurance_id VARCHAR(30);
-- Rename the table
-- EXEC sp_rename 'Patient', 'PatientDetails'; in sql server
RENAME TABLE Patient TO PatientDetails;
-- Drop a named constraint (if it exists)
ALTER TABLE Billing
DROP CONSTRAINT CHK_BillAmount;