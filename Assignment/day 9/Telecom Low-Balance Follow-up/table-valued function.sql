--Scalar function – fn_ValidityDaysLeft

CREATE FUNCTION fn_ValidityDaysLeft
(
    @SubscriberID INT
)
RETURNS INT
AS
BEGIN

    DECLARE @DaysLeft INT;

    SELECT
        @DaysLeft = DATEDIFF
        (
            DAY,
            CAST(GETDATE() AS DATE),
            ValidityEndDate
        )
    FROM Subscribers
    WHERE SubscriberID = @SubscriberID;

    RETURN @DaysLeft;

END;
GO

SELECT
    SubscriberID,
    SubscriberName,
    dbo.fn_ValidityDaysLeft(SubscriberID) AS DaysLeft
FROM Subscribers;

--Inline table-valued function – Last five recharges

CREATE FUNCTION fn_LastFiveRecharges
(
    @SubscriberID INT
)
RETURNS TABLE
AS
RETURN
(
    SELECT TOP 5
        RechargeID,
        SubscriberID,
        RechargeAmount,
        RechargeDate
    FROM RechargeHistory
    WHERE SubscriberID = @SubscriberID
    ORDER BY RechargeDate DESC, RechargeID DESC
);
GO

SELECT *
FROM dbo.fn_LastFiveRecharges(101);