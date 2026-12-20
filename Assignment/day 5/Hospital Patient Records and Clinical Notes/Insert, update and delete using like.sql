
INSERT INTO Patient (PatientID,PatientName,Address) VALUES
(1,'Ravi','Chennai'), (2,'Priya','Coimbatore'),
(3,'Arjun','Madurai'), (4,'Sneha','Salem'), (5,'Kiran','Trichy');

INSERT INTO Department (DepartmentID,DepartmentName) VALUES
(1,'Cardiology'), (2,'Neurology'), (3,'Orthopaedics');

INSERT INTO Doctor (DoctorID,DoctorName,DepartmentID) VALUES
(101,'Kumar',1), (102,'Arun',2), (103,'Suresh',3),
(104,'Raj',1), (105,'Meena',2);

INSERT INTO Visit
(VisitID,PatientID,DoctorID,VisitDate,Diagnosis) VALUES
(1,1,101,'2026-12-01','Fever'),
(2,2,102,'2026-12-05','Headache'),
(3,3,103,'2026-11-10','Back Pain'),
(4,4,104,'2026-12-12','Chest Pain'),
(5,5,105,'2026-10-15','Migraine');

INSERT INTO Billing (BillID,VisitID,BillAmount) VALUES
(1,1,500), (2,2,800), (3,3,1200), (4,4,1500), (5,5,900);

-- Update patient address
UPDATE Patient
SET Address = 'Coimbatore'
WHERE PatientID = 1;

-- Delete dependent billing first, then the visit
DELETE FROM Billing WHERE VisitID = 5;
DELETE FROM Visit WHERE VisitID = 5;

-- Patients who visited in December 2026
SELECT p.PatientID, p.PatientName, v.VisitDate, v.Diagnosis
FROM Patient AS p
JOIN Visit AS v ON p.PatientID = v.PatientID
WHERE v.VisitDate >= '2026-12-01'
 AND v.VisitDate < '2027-01-01';
 
-- Doctors in Cardiology (LIKE pattern)
SELECT d.DoctorID, d.DoctorName, dep.DepartmentName
FROM Doctor AS d
JOIN Department AS dep ON d.DepartmentID = dep.DepartmentID
WHERE dep.DepartmentName LIKE '%Cardio%';