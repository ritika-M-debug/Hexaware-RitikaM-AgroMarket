CREATE TABLE Seats
(
    SeatID INT PRIMARY KEY,
    FlightID INT,
    SeatNumber VARCHAR(10),
    Status VARCHAR(20)
);

CREATE TABLE Bookings
(
    BookingID INT PRIMARY KEY,
    PassengerName VARCHAR(50),
    SeatID INT,
    Fare DECIMAL(10,2)
);



INSERT INTO Seats
VALUES (1, 101, 'A1', 'Available');



DECLARE @SeatID INT = 1;
DECLARE @BookingID INT = 1001;

BEGIN TRY

    BEGIN TRAN;

    -- Reserve seat only if available
    UPDATE Seats WITH (UPDLOCK, HOLDLOCK)
    SET Status = 'Booked'
    WHERE SeatID = @SeatID
      AND Status = 'Available';

    IF @@ROWCOUNT = 0
        THROW 50001, 'Seat is already booked', 1;

    -- Insert booking
    INSERT INTO Bookings
    VALUES
    (
        @BookingID,
        'Ravi',
        @SeatID,
        5000
    );

    COMMIT TRAN;

    PRINT 'Seat booked successfully';

END TRY

BEGIN CATCH

    IF XACT_STATE() <> 0
        ROLLBACK TRAN;

    PRINT ERROR_MESSAGE();

END CATCH;