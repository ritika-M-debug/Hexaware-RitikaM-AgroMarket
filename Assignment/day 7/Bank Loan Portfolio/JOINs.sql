-- 1. Find loans overdue by more than three instalments.
SELECT
    LoanID,
    CustomerID,
    TotalInstalments,
    PaidInstalments,
    TotalInstalments - PaidInstalments AS PendingInstalments
FROM Loans
WHERE TotalInstalments - PaidInstalments > 3;

-- 2. Find customers with loans in more than one branch.
SELECT
    c.CustomerID,
    c.CustomerName,
    COUNT(DISTINCT l.BranchID) AS BranchCount
FROM Customers c
INNER JOIN Loans l
    ON c.CustomerID = l.CustomerID
GROUP BY c.CustomerID, c.CustomerName
HAVING COUNT(DISTINCT l.BranchID) > 1;

-- 3. Find guarantors who are also borrowers using SELF JOIN.
SELECT DISTINCT
    g.CustomerID AS GuarantorID,
    gc.CustomerName AS GuarantorName,
    l.CustomerID AS BorrowerID,
    bc.CustomerName AS BorrowerName
FROM Guarantors g
INNER JOIN Customers gc
    ON g.CustomerID = gc.CustomerID
INNER JOIN Loans l
    ON g.LoanID = l.LoanID
INNER JOIN Customers bc
    ON l.CustomerID = bc.CustomerID
WHERE g.CustomerID = l.CustomerID;

-- 4. Find branches with no loans.
SELECT
    b.BranchID,
    b.BranchName
FROM Branches b
LEFT JOIN Loans l
    ON b.BranchID = l.BranchID
WHERE l.LoanID IS NULL;

-- 5. Display all loans with customer names.
SELECT
    l.LoanID,
    c.CustomerName,
    l.LoanAmount
FROM Loans l
INNER JOIN Customers c
    ON l.CustomerID = c.CustomerID;
    
-- 6. Display loan details with branch names.
SELECT
    l.LoanID,
    l.LoanAmount,
    b.BranchName
FROM Loans l
INNER JOIN Branches b
    ON l.BranchID = b.BranchID;

-- 7. Display all customers and their loan details, including customers without loans.
SELECT
    c.CustomerID,
    c.CustomerName,
    l.LoanID,
    l.LoanAmount
FROM Customers c
LEFT JOIN Loans l
    ON c.CustomerID = l.CustomerID;


--  8. Display loan details with repayment information.
SELECT
    l.LoanID,
    l.LoanAmount,
    r.RepaymentID,
    r.Amount,
    r.RepaymentDate
FROM Loans l
LEFT JOIN Repayments r
    ON l.LoanID = r.LoanID;


--  9. Find loans with their customer and branch information.
SELECT
    l.LoanID,
    c.CustomerName,
    b.BranchName,
    l.LoanAmount
FROM Loans l
INNER JOIN Customers c
    ON l.CustomerID = c.CustomerID
INNER JOIN Branches b
    ON l.BranchID = b.BranchID;


-- 10. Find customers and their guarantors.
SELECT
    borrower.CustomerName AS Borrower,
    guarantor.CustomerName AS Guarantor
FROM Loans l
INNER JOIN Customers borrower
    ON l.CustomerID = borrower.CustomerID
INNER JOIN Guarantors g
    ON l.LoanID = g.LoanID
INNER JOIN Customers guarantor
    ON g.CustomerID = guarantor.CustomerID;
