USE cinema_booking_db;

-- Display all tables
SELECT * FROM Customer;
SELECT * FROM Movie;
SELECT * FROM CinemaHall;
SELECT * FROM Screening;
SELECT * FROM Seat;
SELECT * FROM Booking;
SELECT * FROM Payment;

-- UPDATE operation
START TRANSACTION;

UPDATE Movie
SET Duration = 185
WHERE MovieID = 1;

SELECT * FROM Movie;

ROLLBACK;

-- DELETE operation
START TRANSACTION;

DELETE FROM Payment
WHERE PaymentID = 2;

SELECT * FROM Payment;

ROLLBACK;

-- WHERE clause
SELECT * FROM Movie
WHERE Genre = 'Action';

-- WHERE and ORDER BY
SELECT * FROM Screening
WHERE ScreeningDate >= CURDATE()
ORDER BY ScreeningDate ASC;

-- JOIN operation
SELECT c.FirstName, c.LastName, m.Title, b.BookingDate
FROM Booking b
JOIN Customer c ON b.CustomerID = c.CustomerID
JOIN Screening s ON b.ScreeningID = s.ScreeningID
JOIN Movie m ON s.MovieID = m.MovieID;

-- GROUP BY operation
SELECT m.Title, COUNT(b.BookingID) AS TotalTickets
FROM Movie m
JOIN Screening s ON m.MovieID = s.MovieID
JOIN Booking b ON s.ScreeningID = b.ScreeningID
GROUP BY m.MovieID, m.Title;

-- Display booking details using VIEW
SELECT * FROM bookingdetails;

-- Display indexes
SHOW INDEX FROM Movie;
