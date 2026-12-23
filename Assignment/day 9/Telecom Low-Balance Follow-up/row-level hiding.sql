CREATE DATABASE TelecomDB;
GO

USE TelecomDB;
GO

CREATE TABLE Subscribers
(
    SubscriberID INT PRIMARY KEY,
    SubscriberName VARCHAR(100),
    MobileNumber VARCHAR(15),
    SubscriberType VARCHAR(20),
    Balance DECIMAL(10,2),
    PlanID INT,
    ValidityEndDate DATE
);

CREATE TABLE RechargeHistory
(
    RechargeID INT IDENTITY(1,1) PRIMARY KEY,
    SubscriberID INT,
    RechargeAmount DECIMAL(10,2),
    RechargeDate DATETIME DEFAULT GETDATE(),

    FOREIGN KEY (SubscriberID)
    REFERENCES Subscribers(SubscriberID)
);

CREATE TABLE Notifications
(
    NotificationID INT IDENTITY(1,1) PRIMARY KEY,
    SubscriberID INT,
    Message VARCHAR(200),
    IsRead BIT DEFAULT 0,
    NotificationDate DATETIME DEFAULT GETDATE()
);

INSERT INTO Subscribers
VALUES
(101, 'Ravi', '9876543210', 'Prepaid', 30, 1, '2027-01-10'),
(102, 'Priya', '9876543211', 'Prepaid', 100, 2, '2027-02-10'),
(103, 'Arjun', '9876543212', 'Postpaid', 200, 3, '2027-03-10'),
(104, 'Sneha', '9876543213', 'Prepaid', 40, 1, '2027-01-05');

INSERT INTO RechargeHistory
(SubscriberID, RechargeAmount)
VALUES
(101, 100),
(101, 50),
(102, 200),
(104, 100),
(104, 50);


--Create vw_prepaid_subscribers

CREATE VIEW vw_prepaid_subscribers
AS
SELECT
    SubscriberID,
    SubscriberName,
    MobileNumber,
    Balance,
    PlanID,
    ValidityEndDate
FROM Subscribers
WHERE SubscriberType = 'Prepaid';
GO

SELECT * FROM vw_prepaid_subscribers;


--Create vw_recharge_summary

CREATE VIEW vw_recharge_summary
AS
SELECT
    S.SubscriberID,
    S.SubscriberName,
    COUNT(R.RechargeID) AS TotalRecharges,
    ISNULL(SUM(R.RechargeAmount), 0) AS TotalRechargeAmount
FROM Subscribers S
LEFT JOIN RechargeHistory R
    ON S.SubscriberID = R.SubscriberID
GROUP BY
    S.SubscriberID,
    S.SubscriberName;
GO

SELECT * FROM vw_recharge_summary;

--Row-level hiding of postpaid users

SELECT *
FROM vw_prepaid_subscribers
WHERE SubscriberID = 103;