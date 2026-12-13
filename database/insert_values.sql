USE EventProDB;
GO

INSERT INTO Venue (VenueName, City, Capacity)
VALUES
('Sunrise Convention Centre', 'Chennai', 600),
('Royal Orchid Hall', 'Coimbatore', 450),
('Kongu Cultural Centre', 'Erode', 350),
('Millennium Auditorium', 'Salem', 700),
('Pearl Banquet Hall', 'Tiruppur', 280),
('Grand Palace', 'Chennai', 500),
('City Convention Hall', 'Coimbatore', 300),
('Open Air Stadium', 'Salem', 1000),
('Royal Banquet Hall', 'Tiruppur', 250),
('Green Valley Convention Centre', 'Erode', 400);
GO

INSERT INTO Event
(EventName, VenueID, EventDate, TicketsSold, Status)
VALUES
('Food Carnival', 1, '2027-04-10', 20, 'Scheduled'),
('Music Awards', 2, '2027-04-15', 20, 'Scheduled'),
('Art Exhibition', 3, '2027-04-20', 20, 'Scheduled'),
('Technology Summit', 4, '2027-04-25', 20, 'Scheduled'),
('College Fest', 5, '2027-05-01', 20, 'Scheduled'),
('Music Festival', 6, '2027-05-05', 20, 'Scheduled'),
('Tech Conference', 7, '2027-05-10', 20, 'Scheduled'),
('Cultural Night', 8, '2027-05-15', 20, 'Scheduled'),
('Startup Expo', 9, '2027-05-20', 20, 'Scheduled'),
('Business Summit', 10, '2027-05-25', 20, 'Scheduled');
GO

INSERT INTO Attendee (FirstName, LastName, Email)
VALUES
('Asha', 'Patil', 'asha@example.com'),
('Ravi', 'Kumar', 'ravi@example.com'),
('Meera', 'Iyer', 'meera@example.com'),
('John', 'Dsouza', 'john@example.com'),
('Priya', 'Sharma', 'priya@example.com'),
('Karthik', 'Rajan', 'karthik@example.com'),
('Divya', 'Krishnan', 'divya@example.com'),
('Arun', 'Prakash', 'arun@example.com'),
('Sneha', 'Ramesh', 'sneha@example.com'),
('Vikram', 'Suresh', 'vikram@example.com');
GO

INSERT INTO Vendor (VendorName, ServiceType)
VALUES
('Fresh Feast Catering', 'Catering'),
('Click Moments', 'Photography'),
('Dream Decor', 'Decoration'),
('Sound Masters', 'Sound and Lighting'),
('Royal Transport', 'Transportation'),
('Elite Catering Services', 'Catering'),
('Capture Studio', 'Photography'),
('Elegant Events Decor', 'Decoration'),
('Pro Audio Systems', 'Sound and Lighting'),
('Speedy Travels', 'Transportation');
GO

INSERT INTO VendorBooking
(EventID, VendorID, BookingDate, Cost)
VALUES
(1, 1, '2027-04-01', 22000.00),
(2, 2, '2027-04-02', 14000.00),
(3, 3, '2027-04-03', 16000.00),
(4, 4, '2027-04-04', 19000.00),
(5, 5, '2027-04-05', 12000.00),
(6, 6, '2027-04-26', 25000.00),
(7, 7, '2027-04-27', 18000.00),
(8, 8, '2027-04-28', 13000.00),
(9, 9, '2027-04-29', 20000.00),
(10, 10, '2027-04-30', 15000.00);
GO

INSERT INTO Ticket
(EventID, AttendeeID, TicketType, Price, PurchaseDate)
SELECT
    E.EventID,
    A.AttendeeID,
    T.TicketType,
    T.Price,
    '2026-12-01'
FROM Event E
CROSS JOIN Attendee A
CROSS JOIN
(
    VALUES
    ('VIP', 2500.00),
    ('General', 1000.00)
) AS T(TicketType, Price);
GO

