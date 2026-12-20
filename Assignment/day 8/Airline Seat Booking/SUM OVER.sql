WITH FlightReport AS
(
    SELECT
        BookingID,
        PassengerName,
        FlightID,
        Fare,

        RANK() OVER
        (
            PARTITION BY FlightID
            ORDER BY Fare DESC
        ) AS FareRank

    FROM PassengerBookings
)

SELECT
    BookingID,
    PassengerName,
    FlightID,
    Fare,
    FareRank,

    SUM(Fare) OVER
    (
        PARTITION BY FlightID
        ORDER BY Fare DESC, BookingID
        ROWS BETWEEN UNBOUNDED PRECEDING
        AND CURRENT ROW
    ) AS RunningRevenue

FROM FlightReport

ORDER BY FlightID, Fare DESC, BookingID;

-- Understand SUM() OVER()
 SUM(Fare) OVER
(
    PARTITION BY FlightID
    ORDER BY Fare DESC
    ROWS BETWEEN UNBOUNDED PRECEDING
    AND CURRENT ROW
)