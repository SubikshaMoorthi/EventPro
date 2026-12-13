CREATE TABLE Venue
(
    VenueID INT IDENTITY(1,1),
    VenueName NVARCHAR(100) NOT NULL,
    City NVARCHAR(50) NOT NULL,
    Capacity INT NOT NULL,

    CONSTRAINT PK_Venue
        PRIMARY KEY (VenueID),

    CONSTRAINT CK_Venue_Capacity
        CHECK (Capacity > 0)
);
GO

CREATE TABLE Event
(
    EventID INT IDENTITY(1,1),
    EventName NVARCHAR(100) NOT NULL,
    VenueID INT NOT NULL,
    EventDate DATE NOT NULL,
    TicketsSold INT NOT NULL DEFAULT 0,
    Status NVARCHAR(30) NOT NULL,

    CONSTRAINT PK_Event
        PRIMARY KEY (EventID),

    CONSTRAINT FK_Event_Venue
        FOREIGN KEY (VenueID)
        REFERENCES Venue(VenueID),

    CONSTRAINT CK_Event_TicketsSold
        CHECK (TicketsSold >= 0)
);
GO

CREATE TABLE Attendee
(
    AttendeeID INT IDENTITY(1,1),
    FirstName NVARCHAR(50) NOT NULL,
    LastName NVARCHAR(50) NOT NULL,
    Email NVARCHAR(100) NOT NULL,

    CONSTRAINT PK_Attendee
        PRIMARY KEY (AttendeeID),

    CONSTRAINT UQ_Attendee_Email
        UNIQUE (Email)
);
GO

CREATE TABLE Ticket
(
    TicketID INT IDENTITY(1,1),
    EventID INT NOT NULL,
    AttendeeID INT NOT NULL,
    TicketType NVARCHAR(30) NOT NULL,
    Price DECIMAL(10,2) NOT NULL,
    PurchaseDate DATE NOT NULL,

    CONSTRAINT PK_Ticket
        PRIMARY KEY (TicketID),

    CONSTRAINT FK_Ticket_Event
        FOREIGN KEY (EventID)
        REFERENCES Event(EventID),

    CONSTRAINT FK_Ticket_Attendee
        FOREIGN KEY (AttendeeID)
        REFERENCES Attendee(AttendeeID),

    CONSTRAINT CK_Ticket_Price
        CHECK (Price >= 0)
);
GO


CREATE TABLE Vendor
(
    VendorID INT IDENTITY(1,1),
    VendorName NVARCHAR(100) NOT NULL,
    ServiceType NVARCHAR(50) NOT NULL,

    CONSTRAINT PK_Vendor
        PRIMARY KEY (VendorID)
);
GO

CREATE TABLE VendorBooking
(
    BookingID INT IDENTITY(1,1),
    EventID INT NOT NULL,
    VendorID INT NOT NULL,
    BookingDate DATE NOT NULL,
    Cost DECIMAL(10,2) NOT NULL,

    CONSTRAINT PK_VendorBooking
        PRIMARY KEY (BookingID),

    CONSTRAINT FK_VendorBooking_Event
        FOREIGN KEY (EventID)
        REFERENCES Event(EventID),

    CONSTRAINT FK_VendorBooking_Vendor
        FOREIGN KEY (VendorID)
        REFERENCES Vendor(VendorID),

    CONSTRAINT CK_VendorBooking_Cost
        CHECK (Cost >= 0)
);
GO