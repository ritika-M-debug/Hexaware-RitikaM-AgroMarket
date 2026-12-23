CREATE PROCEDURE usp_Recharge
(
    @SubscriberID INT,
    @Amount DECIMAL(10,2),
    @PlanID INT,
    @NewBalance DECIMAL(10,2) OUTPUT
)
AS
BEGIN

    SET NOCOUNT ON;

    BEGIN TRY

        BEGIN TRANSACTION;

        -- Validate recharge amount
        IF @Amount <= 0
        BEGIN
            THROW 50001, 'Recharge amount must be greater than zero.', 1;
        END;

        -- Validate subscriber and plan
        IF NOT EXISTS
        (
            SELECT 1
            FROM Subscribers
            WHERE SubscriberID = @SubscriberID
              AND PlanID = @PlanID
              AND SubscriberType = 'Prepaid'
        )
        BEGIN
            THROW 50002, 'Invalid subscriber or plan.', 1;
        END;

        -- Update balance
        UPDATE Subscribers
        SET Balance = Balance + @Amount
        WHERE SubscriberID = @SubscriberID
          AND PlanID = @PlanID
          AND SubscriberType = 'Prepaid';

        -- Get new balance
        SELECT @NewBalance = Balance
        FROM Subscribers
        WHERE SubscriberID = @SubscriberID;

        -- Insert recharge history
        INSERT INTO RechargeHistory
        (
            SubscriberID,
            RechargeAmount
        )
        VALUES
        (
            @SubscriberID,
            @Amount
        );

        COMMIT TRANSACTION;

    END TRY

    BEGIN CATCH

        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;

        SET @NewBalance = NULL;

        THROW;

    END CATCH

END;
GO

DECLARE @Balance DECIMAL(10,2);

EXEC usp_Recharge
    @SubscriberID = 101,
    @Amount = 100,
    @PlanID = 1,
    @NewBalance = @Balance OUTPUT;

SELECT @Balance AS NewBalance;