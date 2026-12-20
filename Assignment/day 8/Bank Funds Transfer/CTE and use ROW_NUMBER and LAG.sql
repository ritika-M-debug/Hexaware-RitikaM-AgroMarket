CREATE TABLE BankTransactions
(
    TransactionID INT PRIMARY KEY,
    AccountID INT,
    TransactionDate DATE,
    Amount DECIMAL(12,2),
    Balance DECIMAL(12,2)
);


INSERT INTO BankTransactions VALUES
(1, 101, '2026-12-01', 5000, 25000),
(2, 101, '2026-12-05', -2000, 23000),
(3, 101, '2026-12-10', 3000, 26000),
(4, 101, '2026-12-15', -1000, 25000);


WITH MonthlyStatement AS
(
    SELECT
        TransactionID,
        AccountID,
        TransactionDate,
        Amount,
        Balance,

        ROW_NUMBER() OVER
        (
            PARTITION BY AccountID
            ORDER BY TransactionDate
        ) AS TransactionNumber,

        LAG(Balance, 1) OVER
        (
            PARTITION BY AccountID
            ORDER BY TransactionDate
        ) AS PreviousBalance

    FROM BankTransactions

    WHERE TransactionDate >= '2026-12-01'
      AND TransactionDate < '2027-01-01'
)

SELECT *
FROM MonthlyStatement
ORDER BY AccountID, TransactionDate;


Transaction ID	Amount	Balance	Previous balance	Row number
1	5,000	25,000	NULL	1
2	-2,000	23,000	25,000	2
3	3,000	26,000	23,000	3
4	-1,000	25,000	26,000	4


LAG(Balance, 1) OVER
(
    ORDER BY TransactionDate
)