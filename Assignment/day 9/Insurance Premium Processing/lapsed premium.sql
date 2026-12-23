--Cursor-based solution

CREATE PROCEDURE usp_MarkLapsedPolicies_Cursor
AS
BEGIN

    SET NOCOUNT ON;

    DECLARE @PolicyID INT;

    DECLARE PolicyCursor CURSOR FOR

    SELECT PolicyID
    FROM Policies
    WHERE PolicyEndDate < CAST(GETDATE() AS DATE)
      AND Status = 'Active';

    OPEN PolicyCursor;

    FETCH NEXT FROM PolicyCursor INTO @PolicyID;

    WHILE @@FETCH_STATUS = 0
    BEGIN

        UPDATE Policies
        SET Status = 'Lapsed'
        WHERE PolicyID = @PolicyID;

        INSERT INTO PolicyFollowUpLog
        (
            PolicyID,
            Remarks
        )
        VALUES
        (
            @PolicyID,
            'Policy marked as Lapsed'
        );

        FETCH NEXT FROM PolicyCursor INTO @PolicyID;

    END;

    CLOSE PolicyCursor;

    DEALLOCATE PolicyCursor;

END;
GO


EXEC usp_MarkLapsedPolicies_Cursor;


--Set-based solution

BEGIN TRANSACTION;

DECLARE @UpdatedPolicies TABLE
(
    PolicyID INT
);

UPDATE Policies
SET Status = 'Lapsed'
OUTPUT INSERTED.PolicyID
INTO @UpdatedPolicies(PolicyID)
WHERE PolicyEndDate < CAST(GETDATE() AS DATE)
  AND Status = 'Active';

INSERT INTO PolicyFollowUpLog
(
    PolicyID,
    Remarks
)
SELECT
    PolicyID,
    'Policy marked as Lapsed'
FROM @UpdatedPolicies;

COMMIT TRANSACTION;

















