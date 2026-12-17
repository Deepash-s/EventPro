USE EventProDB;
GO

BEGIN TRANSACTION;

-- Valid capacity
INSERT INTO Venue (VenueName, City, Capacity)
VALUES ('Test Venue', 'Chennai', 100);

-- Valid unique email
INSERT INTO Attendee (FirstName, LastName, Email)
VALUES ('Test', 'User', 'test@example.com');

-- Valid VenueID and default values
INSERT INTO Event (EventName, VenueID, EventDate)
VALUES ('Test Event', 1, '2027-04-01T10:00:00');

-- Verify both default constraints
SELECT EventName, TicketsSold, Status
FROM Event
WHERE EventName = 'Test Event';

-- Valid EventID, AttendeeID and zero price
INSERT INTO Ticket (
    EventID, AttendeeID, TicketType,
    Price, PurchaseDate
)
VALUES (1, 1, 'GeneralAdmission', 0, SYSDATETIME());

-- Valid EventID and VendorID
INSERT INTO VendorBooking (
    EventID, VendorID, BookingDate, Cost
)
VALUES (1, 1, '2027-04-01', 5000);

ROLLBACK TRANSACTION;

-- Test invalid venue capacity
BEGIN TRANSACTION;

BEGIN TRY
    INSERT INTO Venue (VenueName, City, Capacity)
    VALUES ('Invalid Venue', 'Chennai', 0);

    PRINT 'FAIL: Invalid capacity accepted';
END TRY
BEGIN CATCH
    SELECT ERROR_NUMBER() AS ErrorNumber,
           ERROR_MESSAGE() AS ErrorMessage;
END CATCH;

ROLLBACK TRANSACTION;

--Negative ticket price
BEGIN TRANSACTION;

BEGIN TRY

    INSERT INTO Ticket (
    EventID, AttendeeID, TicketType,
    Price, PurchaseDate)
    VALUES (1, 1, 'VIP', -500, SYSDATETIME());
    PRINT 'FAIL: Invalid record accepted';

END TRY
BEGIN CATCH

    SELECT ERROR_NUMBER() AS ErrorNumber,
           ERROR_MESSAGE() AS ErrorMessage;

END CATCH;

ROLLBACK TRANSACTION;

-- Duplicate attendee email
BEGIN TRANSACTION;

BEGIN TRY

    INSERT INTO Attendee (FirstName, LastName, Email)
    VALUES ('Duplicate', 'User', 'arun@example.com');

    PRINT 'FAIL: Invalid record accepted';

END TRY
BEGIN CATCH

    SELECT ERROR_NUMBER() AS ErrorNumber,
           ERROR_MESSAGE() AS ErrorMessage;

END CATCH;

ROLLBACK TRANSACTION

-- Invalid TicketsSold value
BEGIN TRANSACTION;

BEGIN TRY

    INSERT INTO Event (
    EventName, VenueID, EventDate, TicketsSold)
    VALUES (
    'Invalid Event', 1,
    '2027-04-01T10:00:00', NULL);

    PRINT 'FAIL: Invalid record accepted';

END TRY
BEGIN CATCH

    SELECT ERROR_NUMBER() AS ErrorNumber,
           ERROR_MESSAGE() AS ErrorMessage;

END CATCH;

ROLLBACK TRANSACTION;

-- Invalid Status value
BEGIN TRANSACTION;

BEGIN TRY

    INSERT INTO Event (
    EventName, VenueID, EventDate, Status)
    VALUES (
    'Invalid Event', 1,
    '2027-04-01T10:00:00', NULL);

    PRINT 'FAIL: Invalid record accepted';

END TRY
BEGIN CATCH

    SELECT ERROR_NUMBER() AS ErrorNumber,
           ERROR_MESSAGE() AS ErrorMessage;

END CATCH;

ROLLBACK TRANSACTION;

-- Invalid VenueID in Event
BEGIN TRANSACTION;

BEGIN TRY

    INSERT INTO Event (EventName, VenueID, EventDate)
    VALUES ('Invalid Event', 9999, '2027-04-01T10:00:00');

    PRINT 'FAIL: Invalid record accepted';

END TRY
BEGIN CATCH

    SELECT ERROR_NUMBER() AS ErrorNumber,
           ERROR_MESSAGE() AS ErrorMessage;

END CATCH;

ROLLBACK TRANSACTION;

--Invalid EventID in Ticket
BEGIN TRANSACTION

BEGIN TRY

    INSERT INTO Ticket (
    EventID, AttendeeID, TicketType,
    Price, PurchaseDate)
    VALUES (9999, 1, 'VIP', 1500, SYSDATETIME());
    
    PRINT 'FAIL: Invalid record accepted';

END TRY
BEGIN CATCH

    SELECT ERROR_NUMBER() AS ErrorNumber,
           ERROR_MESSAGE() AS ErrorMessage;

END CATCH;

ROLLBACK TRANSACTION;

-- Invalid AttendeeID in Ticket

BEGIN TRANSACTION

BEGIN TRY

    INSERT INTO Ticket (
    EventID, AttendeeID, TicketType,
    Price, PurchaseDate)
    VALUES (1, 9999, 'VIP', 1500, SYSDATETIME());

    PRINT 'FAIL: Invalid record accepted';

END TRY
BEGIN CATCH

    SELECT ERROR_NUMBER() AS ErrorNumber,
           ERROR_MESSAGE() AS ErrorMessage;

END CATCH;

ROLLBACK TRANSACTION;

--Invalid EventID in VendorBooking
BEGIN TRANSACTION

BEGIN TRY

    INSERT INTO VendorBooking (
    EventID, VendorID, BookingDate, Cost)
    VALUES (9999, 1, '2027-04-01', 5000);

    PRINT 'FAIL: Invalid record accepted';

END TRY
BEGIN CATCH

    SELECT ERROR_NUMBER() AS ErrorNumber,
           ERROR_MESSAGE() AS ErrorMessage;

END CATCH;

ROLLBACK TRANSACTION;

-- Invalid VendorID in VendorBooking

BEGIN TRANSACTION

BEGIN TRY

    INSERT INTO VendorBooking (
    EventID, VendorID, BookingDate, Cost)
    VALUES (1, 9999, '2027-04-01', 5000);

    PRINT 'FAIL: Invalid record accepted';

END TRY
BEGIN CATCH

    SELECT ERROR_NUMBER() AS ErrorNumber,
           ERROR_MESSAGE() AS ErrorMessage;

END CATCH;

ROLLBACK TRANSACTION;

-- Verification of all primary keys and foreign keys

SELECT
    TABLE_NAME,
    CONSTRAINT_NAME,
    CONSTRAINT_TYPE
FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS
ORDER BY CONSTRAINT_TYPE, TABLE_NAME;

--Default constraints
SELECT
    OBJECT_NAME(parent_object_id) AS TableName,
    name AS ConstraintName,
    definition AS DefaultValue
FROM sys.default_constraints;