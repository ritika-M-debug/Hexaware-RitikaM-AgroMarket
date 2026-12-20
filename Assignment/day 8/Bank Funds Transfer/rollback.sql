BEGIN TRY

    BEGIN TRAN;

    -- Debit sender
    UPDATE Accounts
    SET Balance = Balance - 5000
    WHERE AccountID = 101;

    PRINT 'Amount debited';

    -- Deliberate error
    THROW 50010, 'Artificial transfer failure', 1;

    -- This statement will not execute
    UPDATE Accounts
    SET Balance = Balance + 5000
    WHERE AccountID = 102;

    COMMIT TRAN;

END TRY

BEGIN CATCH

    IF @@TRANCOUNT > 0
        ROLLBACK TRAN;

    PRINT 'Transaction rolled back';
    PRINT ERROR_MESSAGE();

END CATCH;