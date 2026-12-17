USE EventProDB;
GO

INSERT INTO Venue (VenueName, City, Capacity)
VALUES
('Chennai Convention Centre', 'Chennai', 500),
('Marina Event Hall', 'Chennai', 300),
('Coimbatore Trade Centre', 'Coimbatore', 800),
('Madurai Cultural Hall', 'Madurai', 250),
('Trichy Auditorium', 'Trichy', 400),
('Bangalore Expo Centre', 'Bangalore', 1000),
('Hyderabad Grand Arena', 'Hyderabad', 750),
('Kochi Conference Hall', 'Kochi', 350),
('Salem Community Hall', 'Salem', 200),
('Pondicherry Event Centre', 'Pondicherry', 450);

INSERT INTO Attendee (FirstName, LastName, Email)
VALUES
('Arun', 'Kumar', 'arun@example.com'),
('Priya', 'Sharma', 'priya@example.com'),
('Karthik', 'Rajan', 'karthik@example.com'),
('Divya', 'Mohan', 'divya@example.com'),
('Rahul', 'Verma', 'rahul@example.com'),
('Sneha', 'Patel', 'sneha@example.com'),
('Vijay', 'Krishna', 'vijay@example.com'),
('Anitha', 'Ravi', 'anitha@example.com'),
('Sanjay', 'Prakash', 'sanjay@example.com'),
('Meena', 'Suresh', 'meena@example.com');

INSERT INTO Vendor (VendorName, ServiceType)
VALUES
('Elite Catering', 'Catering'),
('Bright Lights', 'Lighting'),
('Sound Masters', 'Audio'),
('Creative Decor', 'Decoration'),
('Secure Events', 'Security'),
('Pixel Studios', 'Photography'),
('Stage Works', 'Stage Setup'),
('Quick Transport', 'Transportation'),
('Digital Media', 'Marketing'),
('Clean Spaces', 'Housekeeping');

INSERT INTO Event (EventName, VenueID, EventDate)
VALUES
('Music Festival', 1, '2027-01-10T18:00:00'),
('Technology Conference', 2, '2027-01-15T09:00:00'),
('Food Festival', 3, '2027-01-20T11:00:00'),
('Cultural Fest', 4, '2027-02-05T17:00:00'),
('Business Summit', 5, '2027-02-10T10:00:00'),
('Startup Expo', 6, '2027-02-15T09:00:00'),
('Dance Festival', 7, '2027-03-01T18:00:00'),
('Education Fair', 8, '2027-03-10T10:00:00'),
('Community Festival', 9, '2027-03-15T16:00:00'),
('Art Exhibition', 10, '2027-03-20T11:00:00');

INSERT INTO Ticket
(EventID, AttendeeID, TicketType, Price, PurchaseDate)
VALUES
-- Event 1: Music Festival
(1, 1, 'General', 500.00, '2026-11-01'),
(1, 2, 'VIP', 1500.00, '2026-11-01'),
(1, 3, 'Premium', 1000.00, '2026-11-02'),
(1, 4, 'General', 500.00, '2026-11-02'),
(1, 5, 'VIP', 1500.00, '2026-11-03'),
(1, 6, 'General', 500.00, '2026-11-03'),
(1, 7, 'Premium', 1000.00, '2026-11-04'),
(1, 8, 'General', 500.00, '2026-11-04'),
(1, 9, 'VIP', 1500.00, '2026-11-05'),
(1, 10, 'General', 500.00, '2026-11-05'),
(1, 1, 'Premium', 1000.00, '2026-11-06'),
(1, 2, 'General', 500.00, '2026-11-06'),
(1, 3, 'VIP', 1500.00, '2026-11-07'),
(1, 4, 'Premium', 1000.00, '2026-11-07'),
(1, 5, 'General', 500.00, '2026-11-08'),
(1, 6, 'VIP', 1500.00, '2026-11-08'),
(1, 7, 'General', 500.00, '2026-11-09'),
(1, 8, 'Premium', 1000.00, '2026-11-09'),
(1, 9, 'General', 500.00, '2026-11-10'),
(1, 10, 'VIP', 1500.00, '2026-11-10'),

-- Event 2: Technology Conference
(2, 1, 'General', 800.00, '2026-11-01'),
(2, 2, 'Premium', 1500.00, '2026-11-01'),
(2, 3, 'VIP', 2500.00, '2026-11-02'),
(2, 4, 'General', 800.00, '2026-11-02'),
(2, 5, 'Premium', 1500.00, '2026-11-03'),
(2, 6, 'VIP', 2500.00, '2026-11-03'),
(2, 7, 'General', 800.00, '2026-11-04'),
(2, 8, 'Premium', 1500.00, '2026-11-04'),
(2, 9, 'General', 800.00, '2026-11-05'),
(2, 10, 'VIP', 2500.00, '2026-11-05'),
(2, 1, 'VIP', 2500.00, '2026-11-06'),
(2, 2, 'General', 800.00, '2026-11-06'),
(2, 3, 'Premium', 1500.00, '2026-11-07'),
(2, 4, 'VIP', 2500.00, '2026-11-07'),
(2, 5, 'General', 800.00, '2026-11-08'),
(2, 6, 'Premium', 1500.00, '2026-11-08'),
(2, 7, 'VIP', 2500.00, '2026-11-09'),
(2, 8, 'General', 800.00, '2026-11-09'),
(2, 9, 'Premium', 1500.00, '2026-11-10'),
(2, 10, 'General', 800.00, '2026-11-10'),

-- Event 3: Food Festival
(3, 1, 'General', 300.00, '2026-11-03'),
(3, 2, 'Premium', 600.00, '2026-11-03'),
(3, 3, 'VIP', 1000.00, '2026-11-04'),
(3, 4, 'General', 300.00, '2026-11-04'),
(3, 5, 'VIP', 1000.00, '2026-11-05'),
(3, 6, 'Premium', 600.00, '2026-11-05'),
(3, 7, 'General', 300.00, '2026-11-06'),
(3, 8, 'General', 300.00, '2026-11-06'),
(3, 9, 'Premium', 600.00, '2026-11-07'),
(3, 10, 'VIP', 1000.00, '2026-11-07'),
(3, 1, 'VIP', 1000.00, '2026-11-08'),
(3, 2, 'General', 300.00, '2026-11-08'),
(3, 3, 'Premium', 600.00, '2026-11-09'),
(3, 4, 'VIP', 1000.00, '2026-11-09'),
(3, 5, 'General', 300.00, '2026-11-10'),
(3, 6, 'General', 300.00, '2026-11-10'),
(3, 7, 'Premium', 600.00, '2026-11-11'),
(3, 8, 'VIP', 1000.00, '2026-11-11'),
(3, 9, 'General', 300.00, '2026-11-12'),
(3, 10, 'Premium', 600.00, '2026-11-12'),

-- Event 4: Cultural Fest
(4, 1, 'General', 400.00, '2026-11-05'),
(4, 2, 'VIP', 1200.00, '2026-11-05'),
(4, 3, 'Premium', 800.00, '2026-11-06'),
(4, 4, 'General', 400.00, '2026-11-06'),
(4, 5, 'Premium', 800.00, '2026-11-07'),
(4, 6, 'VIP', 1200.00, '2026-11-07'),
(4, 7, 'General', 400.00, '2026-11-08'),
(4, 8, 'Premium', 800.00, '2026-11-08'),
(4, 9, 'VIP', 1200.00, '2026-11-09'),
(4, 10, 'General', 400.00, '2026-11-09'),
(4, 1, 'Premium', 800.00, '2026-11-10'),
(4, 2, 'General', 400.00, '2026-11-10'),
(4, 3, 'VIP', 1200.00, '2026-11-11'),
(4, 4, 'Premium', 800.00, '2026-11-11'),
(4, 5, 'General', 400.00, '2026-11-12'),
(4, 6, 'General', 400.00, '2026-11-12'),
(4, 7, 'VIP', 1200.00, '2026-11-13'),
(4, 8, 'General', 400.00, '2026-11-13'),
(4, 9, 'Premium', 800.00, '2026-11-14'),
(4, 10, 'VIP', 1200.00, '2026-11-14'),

-- Event 5: Business Summit
(5, 1, 'General', 1000.00, '2026-11-07'),
(5, 2, 'Premium', 2000.00, '2026-11-07'),
(5, 3, 'VIP', 3500.00, '2026-11-08'),
(5, 4, 'General', 1000.00, '2026-11-08'),
(5, 5, 'VIP', 3500.00, '2026-11-09'),
(5, 6, 'Premium', 2000.00, '2026-11-09'),
(5, 7, 'General', 1000.00, '2026-11-10'),
(5, 8, 'Premium', 2000.00, '2026-11-10'),
(5, 9, 'VIP', 3500.00, '2026-11-11'),
(5, 10, 'General', 1000.00, '2026-11-11'),
(5, 1, 'VIP', 3500.00, '2026-11-12'),
(5, 2, 'General', 1000.00, '2026-11-12'),
(5, 3, 'Premium', 2000.00, '2026-11-13'),
(5, 4, 'VIP', 3500.00, '2026-11-13'),
(5, 5, 'General', 1000.00, '2026-11-14'),
(5, 6, 'General', 1000.00, '2026-11-14'),
(5, 7, 'Premium', 2000.00, '2026-11-15'),
(5, 8, 'VIP', 3500.00, '2026-11-15'),
(5, 9, 'General', 1000.00, '2026-11-16'),
(5, 10, 'Premium', 2000.00, '2026-11-16'),

-- Event 6: Startup Expo
(6, 1, 'General', 600.00, '2026-11-09'),
(6, 2, 'VIP', 2000.00, '2026-11-09'),
(6, 3, 'Premium', 1200.00, '2026-11-10'),
(6, 4, 'General', 600.00, '2026-11-10'),
(6, 5, 'Premium', 1200.00, '2026-11-11'),
(6, 6, 'VIP', 2000.00, '2026-11-11'),
(6, 7, 'General', 600.00, '2026-11-12'),
(6, 8, 'Premium', 1200.00, '2026-11-12'),
(6, 9, 'General', 600.00, '2026-11-13'),
(6, 10, 'VIP', 2000.00, '2026-11-13'),
(6, 1, 'Premium', 1200.00, '2026-11-14'),
(6, 2, 'General', 600.00, '2026-11-14'),
(6, 3, 'VIP', 2000.00, '2026-11-15'),
(6, 4, 'Premium', 1200.00, '2026-11-15'),
(6, 5, 'General', 600.00, '2026-11-16'),
(6, 6, 'General', 600.00, '2026-11-16'),
(6, 7, 'VIP', 2000.00, '2026-11-17'),
(6, 8, 'General', 600.00, '2026-11-17'),
(6, 9, 'Premium', 1200.00, '2026-11-18'),
(6, 10, 'VIP', 2000.00, '2026-11-18'),

-- Event 7: Dance Festival
(7, 1, 'General', 450.00, '2026-11-11'),
(7, 2, 'Premium', 900.00, '2026-11-11'),
(7, 3, 'VIP', 1400.00, '2026-11-12'),
(7, 4, 'General', 450.00, '2026-11-12'),
(7, 5, 'VIP', 1400.00, '2026-11-13'),
(7, 6, 'Premium', 900.00, '2026-11-13'),
(7, 7, 'General', 450.00, '2026-11-14'),
(7, 8, 'General', 450.00, '2026-11-14'),
(7, 9, 'Premium', 900.00, '2026-11-15'),
(7, 10, 'VIP', 1400.00, '2026-11-15'),
(7, 1, 'VIP', 1400.00, '2026-11-16'),
(7, 2, 'General', 450.00, '2026-11-16'),
(7, 3, 'Premium', 900.00, '2026-11-17'),
(7, 4, 'VIP', 1400.00, '2026-11-17'),
(7, 5, 'General', 450.00, '2026-11-18'),
(7, 6, 'General', 450.00, '2026-11-18'),
(7, 7, 'Premium', 900.00, '2026-11-19'),
(7, 8, 'VIP', 1400.00, '2026-11-19'),
(7, 9, 'General', 450.00, '2026-11-20'),
(7, 10, 'Premium', 900.00, '2026-11-20'),

-- Event 8: Education Fair
(8, 1, 'General', 200.00, '2026-11-13'),
(8, 2, 'Premium', 400.00, '2026-11-13'),
(8, 3, 'VIP', 800.00, '2026-11-14'),
(8, 4, 'General', 200.00, '2026-11-14'),
(8, 5, 'Premium', 400.00, '2026-11-15'),
(8, 6, 'VIP', 800.00, '2026-11-15'),
(8, 7, 'General', 200.00, '2026-11-16'),
(8, 8, 'Premium', 400.00, '2026-11-16'),
(8, 9, 'General', 200.00, '2026-11-17'),
(8, 10, 'VIP', 800.00, '2026-11-17'),
(8, 1, 'VIP', 800.00, '2026-11-18'),
(8, 2, 'General', 200.00, '2026-11-18'),
(8, 3, 'Premium', 400.00, '2026-11-19'),
(8, 4, 'VIP', 800.00, '2026-11-19'),
(8, 5, 'General', 200.00, '2026-11-20'),
(8, 6, 'Premium', 400.00, '2026-11-20'),
(8, 7, 'VIP', 800.00, '2026-11-21'),
(8, 8, 'General', 200.00, '2026-11-21'),
(8, 9, 'Premium', 400.00, '2026-11-22'),
(8, 10, 'General', 200.00, '2026-11-22'),

-- Event 9: Community Festival
(9, 1, 'General', 150.00, '2026-11-15'),
(9, 2, 'Premium', 350.00, '2026-11-15'),
(9, 3, 'VIP', 700.00, '2026-11-16'),
(9, 4, 'General', 150.00, '2026-11-16'),
(9, 5, 'VIP', 700.00, '2026-11-17'),
(9, 6, 'Premium', 350.00, '2026-11-17'),
(9, 7, 'General', 150.00, '2026-11-18'),
(9, 8, 'General', 150.00, '2026-11-18'),
(9, 9, 'Premium', 350.00, '2026-11-19'),
(9, 10, 'VIP', 700.00, '2026-11-19'),
(9, 1, 'VIP', 700.00, '2026-11-20'),
(9, 2, 'General', 150.00, '2026-11-20'),
(9, 3, 'Premium', 350.00, '2026-11-21'),
(9, 4, 'VIP', 700.00, '2026-11-21'),
(9, 5, 'General', 150.00, '2026-11-22'),
(9, 6, 'General', 150.00, '2026-11-22'),
(9, 7, 'Premium', 350.00, '2026-11-23'),
(9, 8, 'VIP', 700.00, '2026-11-23'),
(9, 9, 'General', 150.00, '2026-11-24'),
(9, 10, 'Premium', 350.00, '2026-11-24'),

-- Event 10: Art Exhibition
(10, 1, 'General', 250.00, '2026-11-17'),
(10, 2, 'VIP', 1000.00, '2026-11-17'),
(10, 3, 'Premium', 500.00, '2026-11-18'),
(10, 4, 'General', 250.00, '2026-11-18'),
(10, 5, 'Premium', 500.00, '2026-11-19'),
(10, 6, 'VIP', 1000.00, '2026-11-19'),
(10, 7, 'General', 250.00, '2026-11-20'),
(10, 8, 'Premium', 500.00, '2026-11-20'),
(10, 9, 'VIP', 1000.00, '2026-11-21'),
(10, 10, 'General', 250.00, '2026-11-21'),
(10, 1, 'Premium', 500.00, '2026-11-22'),
(10, 2, 'General', 250.00, '2026-11-22'),
(10, 3, 'VIP', 1000.00, '2026-11-23'),
(10, 4, 'Premium', 500.00, '2026-11-23'),
(10, 5, 'General', 250.00, '2026-11-24'),
(10, 6, 'General', 250.00, '2026-11-24'),
(10, 7, 'VIP', 1000.00, '2026-11-25'),
(10, 8, 'General', 250.00, '2026-11-25'),
(10, 9, 'Premium', 500.00, '2026-11-26'),
(10, 10, 'VIP', 1000.00, '2026-11-26');
GO

INSERT INTO VendorBooking (
    EventID, VendorID, BookingDate, Cost
)
VALUES
(1, 1, '2027-01-10', 15000.00),
(2, 2, '2027-01-15', 12000.00),
(3, 3, '2027-01-20', 18000.00),
(4, 4, '2027-02-05', 10000.00),
(5, 5, '2027-02-10', 8000.00),
(6, 6, '2027-02-15', 9000.00),
(7, 7, '2027-03-01', 20000.00),
(8, 8, '2027-03-10', 7000.00),
(9, 9, '2027-03-15', 6000.00),
(10, 10, '2027-03-20', 5000.00);

UPDATE E
SET TicketsSold = (
    SELECT COUNT(*)
    FROM Ticket T
    WHERE T.EventID = E.EventID
)
FROM Event E;

SELECT 'Venue' AS TableName, COUNT(*) AS TotalRows
FROM Venue

UNION ALL

SELECT 'Event', COUNT(*) FROM Event

UNION ALL

SELECT 'Attendee', COUNT(*) FROM Attendee

UNION ALL

SELECT 'Ticket', COUNT(*) FROM Ticket

UNION ALL

SELECT 'Vendor', COUNT(*) FROM Vendor

UNION ALL

SELECT 'VendorBooking', COUNT(*) FROM VendorBooking;

SELECT * FROM Venue;
SELECT * FROM Event;
SELECT * FROM Attendee;
SELECT * FROM Ticket;
SELECT * FROM Vendor;
SELECT * FROM VendorBooking;