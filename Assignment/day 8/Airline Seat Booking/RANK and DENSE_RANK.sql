CREATE TABLE PassengerBookings
(
    BookingID INT,
    PassengerName VARCHAR(50),
    FlightID INT,
    Fare DECIMAL(10,2)
);



INSERT INTO PassengerBookings VALUES
(1, 'Ravi', 101, 5000),
(2, 'Priya', 101, 7000),
(3, 'Arun', 101, 7000),
(4, 'Kiran', 101, 4000),
(5, 'Sneha', 102, 6000),
(6, 'Meena', 102, 8000);



SELECT
    PassengerName,
    FlightID,
    Fare,

    RANK() OVER
    (
        PARTITION BY FlightID
        ORDER BY Fare DESC
    ) AS FareRank,

    DENSE_RANK() OVER
    (
        PARTITION BY FlightID
        ORDER BY Fare DESC
    ) AS DenseFareRank

FROM PassengerBookings;