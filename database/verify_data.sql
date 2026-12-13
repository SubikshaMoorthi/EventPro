
USE EventProDB;
GO

-- 1. Verify record counts in all tables
SELECT 'Venue' AS TableName, COUNT(*) AS TotalRecords FROM Venue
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
GO

-- 2. Verify Event and Venue relationship
SELECT
    E.EventID,
    E.EventName,
    V.VenueName,
    V.City,
    E.EventDate
FROM Event E
INNER JOIN Venue V
    ON E.VenueID = V.VenueID;
GO

-- 3. Verify Ticket relationships
SELECT
    T.TicketID,
    E.EventName,
    A.FirstName,
    A.LastName,
    T.TicketType,
    T.Price
FROM Ticket T
INNER JOIN Event E
    ON T.EventID = E.EventID
INNER JOIN Attendee A
    ON T.AttendeeID = A.AttendeeID;
GO

-- 4. Verify VendorBooking relationships
SELECT
    VB.BookingID,
    E.EventName,
    V.VendorName,
    V.ServiceType,
    VB.BookingDate,
    VB.Cost
FROM VendorBooking VB
INNER JOIN Event E
    ON VB.EventID = E.EventID
INNER JOIN Vendor V
    ON VB.VendorID = V.VendorID;
GO
