CREATE DATABASE BankDB;

USE BankDB;
-- IDENTITY automatically generates sequential numeric values. It starts from 1 and increases by 1 for each inserted record. 
-- in mysql workbench its wasn't work but in microsoft it will 
-- for here it was replace with auto_increment   
CREATE TABLE Customer (
CustomerID INT auto_increment PRIMARY KEY,
CustomerName VARCHAR(100) NOT NULL,
Address VARCHAR(200) NOT NULL
);

CREATE TABLE Branch (
BranchID INT auto_increment PRIMARY KEY,
BranchName VARCHAR(100) NOT NULL UNIQUE
);
CREATE TABLE RelationshipManager (
ManagerID INT auto_increment PRIMARY KEY,
ManagerName VARCHAR(100) NOT NULL,
BranchID INT NOT NULL,
FOREIGN KEY (BranchID) REFERENCES Branch(BranchID)
);
CREATE TABLE Account (
AccountID INT auto_increment PRIMARY KEY,
AccountNo VARCHAR(20) NOT NULL UNIQUE,
CustomerID INT NOT NULL,
BranchID INT NOT NULL,
ManagerID INT NOT NULL,
AccountType VARCHAR(20) NOT NULL,
Balance DECIMAL(12,2) NOT NULL DEFAULT 0,
FOREIGN KEY (CustomerID) REFERENCES Customer(CustomerID)
ON DELETE NO ACTION,
FOREIGN KEY (BranchID) REFERENCES Branch(BranchID)
ON DELETE NO ACTION,
FOREIGN KEY (ManagerID) REFERENCES RelationshipManager(ManagerID)
ON DELETE NO ACTION,
CHECK (AccountType IN ('Savings', 'Current')),
CHECK (AccountType <> 'Savings' OR Balance >= 0)
);
CREATE TABLE CustomerActivity (
ActivityID INT auto_increment PRIMARY KEY,
AccountID INT NOT NULL,
ActivityText VARCHAR(500) NOT NULL,
FOREIGN KEY (AccountID) REFERENCES Account(AccountID)
ON DELETE CASCADE
);