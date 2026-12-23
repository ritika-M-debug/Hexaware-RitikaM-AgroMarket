--Cursor-based solution

CREATE PROCEDURE usp_LowBalanceNotification_Cursor
AS
BEGIN

    SET NOCOUNT ON;

    DECLARE @SubscriberID INT;

    DECLARE SubscriberCursor CURSOR FOR

    SELECT SubscriberID
    FROM Subscribers
    WHERE SubscriberType = 'Prepaid'
      AND Balance < 50;

    OPEN SubscriberCursor;

    FETCH NEXT FROM SubscriberCursor
    INTO @SubscriberID;

    WHILE @@FETCH_STATUS = 0
    BEGIN

        INSERT INTO Notifications
        (
            SubscriberID,
            Message
        )
        VALUES
        (
            @SubscriberID,
            'Your balance is below 50. Please recharge.'
        );

        FETCH NEXT FROM SubscriberCursor
        INTO @SubscriberID;

    END;

    CLOSE SubscriberCursor;

    DEALLOCATE SubscriberCursor;

END;
GO

--Set-based solution using INSERT...SELECT

INSERT INTO Notifications
(
    SubscriberID,
    Message
)
SELECT
    SubscriberID,
    'Your balance is below 50. Please recharge.'
FROM Subscribers
WHERE SubscriberType = 'Prepaid'
  AND Balance < 50;

  
 SELECT * FROM Notifications;

 --Compare execution time

 --Cursor approach:

SET STATISTICS TIME ON;

EXEC usp_LowBalanceNotification_Cursor;

SET STATISTICS TIME OFF;

--Set-based approach:

SET STATISTICS TIME ON;

INSERT INTO Notifications
(
    SubscriberID,
    Message
)
SELECT
    SubscriberID,
    'Your balance is below 50. Please recharge.'
FROM Subscribers
WHERE SubscriberType = 'Prepaid'
  AND Balance < 50;

SET STATISTICS TIME OFF;