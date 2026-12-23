CREATE DATABASE InsuranceDB;
GO

USE InsuranceDB;
GO

CREATE TABLE Customers
(
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100),
    Phone VARCHAR(15),
    Email VARCHAR(100)
);

CREATE TABLE Policies
(
    PolicyID INT PRIMARY KEY,
    CustomerID INT,
    AgentID INT,
    Premium DECIMAL(10,2),
    PolicyStartDate DATE,
    PolicyEndDate DATE,
    Status VARCHAR(30),
    NoClaimYears INT,

    FOREIGN KEY (CustomerID)
    REFERENCES Customers(CustomerID)
);

CREATE TABLE Claims
(
    ClaimID INT PRIMARY KEY,
    PolicyID INT,
    ClaimStatus VARCHAR(30),

    FOREIGN KEY (PolicyID)
    REFERENCES Policies(PolicyID)
);

CREATE TABLE RenewalAudit
(
    AuditID INT IDENTITY(1,1) PRIMARY KEY,
    PolicyID INT,
    OldPremium DECIMAL(10,2),
    NewPremium DECIMAL(10,2),
    RenewalDate DATETIME
);

CREATE TABLE PolicyFollowUpLog
(
    LogID INT IDENTITY(1,1) PRIMARY KEY,
    PolicyID INT,
    Remarks VARCHAR(200),
    LogDate DATETIME DEFAULT GETDATE()
);


CREATE VIEW vw_policy_due
AS
SELECT
    P.PolicyID,
    P.CustomerID,
    C.CustomerName,
    C.Phone,
    C.Email,
    P.Premium,
    P.PolicyEndDate,
    P.Status
FROM Policies P
INNER JOIN Customers C
    ON P.CustomerID = C.CustomerID
WHERE P.PolicyEndDate >= CAST(GETDATE() AS DATE)
  AND P.PolicyEndDate < DATEADD(DAY, 31, CAST(GETDATE() AS DATE));
GO

SELECT * FROM vw_policy_due;

