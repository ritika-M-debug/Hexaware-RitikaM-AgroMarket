SELECT
    b.BranchID,
    b.BranchName
FROM Branches b
WHERE
(
    SELECT MAX(l.LoanAmount)
    FROM Loans l
    WHERE l.BranchID = b.BranchID
) >
(
    SELECT AVG(BranchMaximum)
    FROM
    (
        SELECT
            MAX(LoanAmount) AS BranchMaximum
        FROM Loans
        GROUP BY BranchID
    ) AS BranchMaxima
);