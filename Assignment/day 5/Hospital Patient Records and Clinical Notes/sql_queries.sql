CREATE DATABASE HospitalDB;

USE HospitalDB;

CREATE TABLE Patient (
 PatientID INT PRIMARY KEY,
 PatientName VARCHAR(100) NOT NULL,
 Address VARCHAR(200) NOT NULL
);
CREATE TABLE Department (
 DepartmentID INT PRIMARY KEY,
 DepartmentName VARCHAR(100) NOT NULL UNIQUE
);
CREATE TABLE Doctor (
 DoctorID INT PRIMARY KEY,
 DoctorName VARCHAR(100) NOT NULL,
 DepartmentID INT NOT NULL,
 FOREIGN KEY (DepartmentID) REFERENCES Department(DepartmentID)
);
CREATE TABLE Visit (
 VisitID INT PRIMARY KEY,
 PatientID INT NOT NULL,
 DoctorID INT NOT NULL,
 VisitDate DATE NOT NULL,
 Diagnosis VARCHAR(200),
 Prescription VARCHAR(300),
 Status VARCHAR(20) NOT NULL DEFAULT 'Open',
 FOREIGN KEY (PatientID) REFERENCES Patient(PatientID),
 FOREIGN KEY (DoctorID) REFERENCES Doctor(DoctorID),
 CONSTRAINT CHK_VisitDate
 CHECK (VisitDate <= CAST(GETDATE() AS DATE)),
 CONSTRAINT CHK_VisitStatus
 CHECK (Status IN ('Open','Closed','Cancelled'))
);
CREATE TABLE Billing (
 BillID INT PRIMARY KEY,
 VisitID INT NOT NULL UNIQUE,
 BillAmount DECIMAL(10,2) NOT NULL,
 FOREIGN KEY (VisitID) REFERENCES Visit(VisitID),
 CONSTRAINT CHK_BillAmount CHECK (BillAmount >= 0)
);

INSERT INTO Visit
(VisitID, PatientID, DoctorID, VisitDate, Diagnosis)
VALUES
(1, 1, 101, '2026-12-01', 'Fever');
SELECT * FROM Visit;
