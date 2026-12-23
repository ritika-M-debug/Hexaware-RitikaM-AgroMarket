CREATE PROCEDURE usp_RenewPolicy
(
    @PolicyID INT
)
AS
BEGIN

    SET NOCOUNT ON;

    DECLARE @OldPremium DECIMAL(10,2);
    DECLARE @NewPremium DECIMAL(10,2);
    DECLARE @NoClaimYears INT;

    BEGIN TRY

        BEGIN TRANSACTION;

        -- Check whether policy exists and is active
        IF NOT EXISTS
        (
            SELECT 1
            FROM Policies
            WHERE PolicyID = @PolicyID
              AND Status = 'Active'
        )
        BEGIN
            THROW 50001, 'Policy does not exist or is not active.', 1;
        END;

        -- Check pending claims
        IF EXISTS
        (
            SELECT 1
            FROM Claims
            WHERE PolicyID = @PolicyID
              AND ClaimStatus = 'Pending'
        )
        BEGIN
            THROW 50002, 'Policy has a pending claim.', 1;
        END;

        -- Get current premium
        SELECT
            @OldPremium = Premium,
            @NoClaimYears = NoClaimYears
        FROM Policies
        WHERE PolicyID = @PolicyID;

        -- Recalculate premium
        SET @NewPremium =
            CASE
                WHEN @NoClaimYears >= 3
                    THEN @OldPremium * 0.90
                WHEN @NoClaimYears >= 1
                    THEN @OldPremium * 0.95
                ELSE @OldPremium
            END;

        -- Update policy
        UPDATE Policies
        SET
            Premium = @NewPremium,
            PolicyStartDate = PolicyEndDate,
            PolicyEndDate = DATEADD(YEAR, 1, PolicyEndDate)
        WHERE PolicyID = @PolicyID;

        -- Insert audit record
        INSERT INTO RenewalAudit
        (
            PolicyID,
            OldPremium,
            NewPremium,
            RenewalDate
        )
        VALUES
        (
            @PolicyID,
            @OldPremium,
            @NewPremium,
            GETDATE()
        );

        COMMIT TRANSACTION;

        SELECT
            @PolicyID AS PolicyID,
            @OldPremium AS OldPremium,
            @NewPremium AS NewPremium;

    END TRY

    BEGIN CATCH

        IF @@TRANCOUNT > 0
            ROLLBACK TRANSACTION;

        THROW;

    END CATCH

END;
GO

EXEC usp_RenewPolicy @PolicyID = 101;