BEGIN TRY

    BEGIN TRAN;

    -- Debit sender
    UPDATE Accounts
    SET Balance = Balance - 5000
    WHERE AccountID = 101;

    -- Credit receiver
    UPDATE Accounts
    SET Balance = Balance + 5000
    WHERE AccountID = 102;

    -- Create savepoint
    SAVE TRAN FeeSavepoint;

    BEGIN TRY

        -- Fee posting
        UPDATE Accounts
        SET Balance = Balance - 100
        WHERE AccountID = 101;

        -- Simulate fee failure
        THROW 50011, 'Fee posting failed', 1;

    END TRY

    BEGIN CATCH

        -- Roll back only fee operation
        ROLLBACK TRAN FeeSavepoint;

        PRINT 'Fee posting cancelled';

    END CATCH;

    -- Transfer is retained
    COMMIT TRAN;

    PRINT 'Transfer successful';

END TRY

BEGIN CATCH

    IF XACT_STATE() <> 0
        ROLLBACK TRAN;

    PRINT ERROR_MESSAGE();

END CATCH;