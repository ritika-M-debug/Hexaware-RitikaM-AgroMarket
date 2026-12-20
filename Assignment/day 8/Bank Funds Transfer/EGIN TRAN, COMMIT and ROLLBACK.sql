CREATE TABLE Accounts
(
    AccountID INT PRIMARY KEY,
    AccountHolder VARCHAR(50),
    Balance DECIMAL(12,2),
    Status VARCHAR(20)
);

INSERT INTO Accounts
VALUES
(101, 'Ravi', 20000, 'Active'),
(102, 'Priya', 10000, 'Active');


DECLARE @FromAccount INT = 101;
DECLARE @ToAccount INT = 102;
DECLARE @Amount DECIMAL(12,2) = 5000;

BEGIN TRY

    BEGIN TRAN;

    -- Validate sender and receiver
    IF NOT EXISTS
    (
        SELECT 1 FROM Accounts
        WHERE AccountID = @FromAccount
    )
        THROW 50001, 'Sender account not found', 1;

    IF NOT EXISTS
    (
        SELECT 1 FROM Accounts
        WHERE AccountID = @ToAccount
    )
        THROW 50002, 'Receiver account not found', 1;

    IF @FromAccount = @ToAccount
        THROW 50003, 'Both accounts cannot be same', 1;

    IF EXISTS
    (
        SELECT 1 FROM Accounts
        WHERE AccountID IN (@FromAccount, @ToAccount)
        AND Status <> 'Active'
    )
        THROW 50004, 'Account is inactive', 1;

    IF NOT EXISTS
    (
        SELECT 1 FROM Accounts
        WHERE AccountID = @FromAccount
        AND Balance >= @Amount
    )
        THROW 50005, 'Insufficient balance', 1;

    -- Debit sender
    UPDATE Accounts
    SET Balance = Balance - @Amount
    WHERE AccountID = @FromAccount;

    -- Credit receiver
    UPDATE Accounts
    SET Balance = Balance + @Amount
    WHERE AccountID = @ToAccount;

    COMMIT TRAN;

    PRINT 'Transfer successful';

END TRY

BEGIN CATCH

    IF @@TRANCOUNT > 0
        ROLLBACK TRAN;

    PRINT ERROR_MESSAGE();

END CATCH;