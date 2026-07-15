CREATE DATABASE AirlineManagementSystem;
USE AirlineManagementSystem;

CREATE TABLE Passenger (
    PassengerID VARCHAR(10) PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    PassportNo VARCHAR(20) UNIQUE NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    PhoneNo VARCHAR(15) NOT NULL,
    Nationality VARCHAR(50) NOT NULL,
    DateOfBirth DATE NOT NULL,
    Age INT
);

CREATE TABLE Flight (
    FlightID VARCHAR(10) PRIMARY KEY,
    AircraftID VARCHAR(10) NOT NULL,
    DepartureAirportID VARCHAR(10) NOT NULL,
    ArrivalAirportID VARCHAR(10) NOT NULL,
    FlightDate DATE NOT NULL,
    DepartureTime DATETIME NOT NULL,
    ArrivalTime DATETIME NOT NULL,
    GateNo VARCHAR(10),
    Status VARCHAR(20) NOT NULL
);

CREATE TABLE Airport (
    AirportID VARCHAR(10) PRIMARY KEY,
    AirportName VARCHAR(100) NOT NULL,
    IATACode VARCHAR(3) NOT NULL,
    City VARCHAR(50) NOT NULL,
    Country VARCHAR(50) NOT NULL,
    TimeZone VARCHAR(50) NOT NULL
);

CREATE TABLE Aircraft (
    AircraftID VARCHAR(10) PRIMARY KEY,
    Model VARCHAR(50) NOT NULL,
    Manufacture VARCHAR(50) NOT NULL,
    Capacity INT NOT NULL
);

CREATE TABLE Employee (
    EmployeeID VARCHAR(10) PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    PhoneNo VARCHAR(15) NOT NULL,
    Role VARCHAR(50) NOT NULL
);

CREATE TABLE Baggage (
    BaggageNo VARCHAR(10) PRIMARY KEY,
    PassengerID VARCHAR(10) NOT NULL,
    Weight DECIMAL(5,2) NOT NULL,
    Type VARCHAR(30) NOT NULL
);

CREATE TABLE Reservation (
    ReservationID VARCHAR(10) PRIMARY KEY,
    PassengerID VARCHAR(10) NOT NULL,
    FlightID VARCHAR(10) NOT NULL,
    ReservationDate DATE NOT NULL,
    SeatNumber VARCHAR(10) NOT NULL,
    Status VARCHAR(20) NOT NULL,
    BookingChannel VARCHAR(30) NOT NULL
);

CREATE TABLE Ticket (
    TicketNo VARCHAR(15) PRIMARY KEY,
    ReservationID VARCHAR(10) NOT NULL,
    IssueDate DATE NOT NULL,
    Price DECIMAL(10,2) NOT NULL,
    TravelClass VARCHAR(20) NOT NULL
);

CREATE TABLE Payment (
    PaymentID VARCHAR(10) PRIMARY KEY,
    TicketNo VARCHAR(15) NOT NULL,
    PaymentDate DATE NOT NULL,
    Amount DECIMAL(10,2) NOT NULL,
    PaymentMethod VARCHAR(30) NOT NULL,
    PaymentStatus VARCHAR(20) NOT NULL
);

CREATE TABLE Maintenance (
    MaintenanceID VARCHAR(10) PRIMARY KEY,
    AircraftID VARCHAR(10) NOT NULL,
    CheckDate DATE NOT NULL,
    NextCheckDate DATE NOT NULL,
    Cost DECIMAL(10,2) NOT NULL,
    Description VARCHAR(255)
);

-- Sample Data for AirlineManagementSystem --

INSERT INTO Passenger 
VALUES
('P001','John','Smith','N12345678','johnsmith@email.com','0712345678','American','1995-04-15',31),
('P002','Emma','Wilson','N23456789','emma@email.com','0723456789','British','1998-11-20',27),
('P003','Liam','Brown','N34567890','liam@email.com','0774567890','Canadian','2000-07-08',26),
('P004','Olivia','Taylor','N45678901','olivia@email.com','0765678901','Australian','1997-02-25',29),
('P005','Noah','Davis','N56789012','noah@email.com','0756789012','Sri Lankan','1999-09-30',26);

INSERT INTO Aircraft 
VALUES
('A001','A320-200','Airbus',180),
('A002','A350-900','Airbus',325),
('A003','737-800','Boeing',189),
('A004','787-9 Dreamliner','Boeing',296),
('A005','ATR 72-600','ATR',72);

INSERT INTO Airport 
VALUES
('AP001','Bandaranaike International Airport','CMB','Katunayake','Sri Lanka','UTC+05:30'),
('AP002','Dubai International Airport','DXB','Dubai','UAE','UTC+04:00'),
('AP003','Singapore Changi Airport','SIN','Singapore','Singapore','UTC+08:00'),
('AP004','Heathrow Airport','LHR','London','United Kingdom','UTC+00:00'),
('AP005','John F. Kennedy International Airport','JFK','New York','United States','UTC-05:00');

INSERT INTO Employee 
VALUES
('E001','James','Anderson','james@airline.com','0711111111','Pilot'),
('E002','Sarah','Williams','sarah@airline.com','0722222222','Co-Pilot'),
('E003','David','Brown','david@airline.com','0733333333','Cabin Crew'),
('E004','Emily','Taylor','emily@airline.com','0744444444','Cabin Crew'),
('E005','Michael','Wilson','michael@airline.com','0755555555','Ground Staff');

INSERT INTO Flight 
VALUES
('F001','A001','AP001','AP002','2026-08-10','2026-08-10 08:30:00','2026-08-10 10:45:00','G12','Scheduled'),
('F002','A002','AP002','AP003','2026-08-11','2026-08-11 14:15:00','2026-08-11 17:00:00','G05','Scheduled'),
('F003','A003','AP003','AP001','2026-08-12','2026-08-12 09:00:00','2026-08-12 11:30:00','G08','Delayed'),
('F004','A004','AP004','AP005','2026-08-13','2026-08-13 13:00:00','2026-08-13 21:00:00','G15','Scheduled'),
('F005','A005','AP005','AP001','2026-08-14','2026-08-14 06:45:00','2026-08-14 15:30:00','G02','Cancelled');

INSERT INTO Reservation 
VALUES
('R001','P001','F001','2026-07-01','12A','Confirmed','Online'),
('R002','P002','F002','2026-07-02','05B','Confirmed','Mobile App'),
('R003','P003','F003','2026-07-03','08C','Pending','Counter'),
('R004','P004','F004','2026-07-04','15D','Confirmed','Online'),
('R005','P005','F005','2026-07-05','10A','Cancelled','Agent');

INSERT INTO Ticket 
VALUES
('T001','R001','2026-07-01',250.00,'Economy'),
('T002','R002','2026-07-02',750.00,'Business'),
('T003','R003','2026-07-03',1200.00,'First Class'),
('T004','R004','2026-07-04',300.00,'Economy'),
('T005','R005','2026-07-05',800.00,'Business');

INSERT INTO Payment 
VALUES
('PAY001','T001','2026-07-01',250.00,'Credit Card','Completed'),
('PAY002','T002','2026-07-02',750.00,'Debit Card','Completed'),
('PAY003','T003','2026-07-03',1200.00,'Online Banking','Completed'),
('PAY004','T004','2026-07-04',300.00,'Cash','Pending'),
('PAY005','T005','2026-07-05',800.00,'Credit Card','Completed');

INSERT INTO Baggage 
VALUES
('B001','P001',23.50,'Checked'),
('B002','P001',7.00,'Carry-On'),
('B003','P002',18.75,'Checked'),
('B004','P003',10.00,'Carry-On'),
('B005','P004',25.00,'Checked');

INSERT INTO Maintenance 
VALUES
('M001','A001','2026-01-10','2026-07-10',15000.00,'Engine inspection'),
('M002','A002','2026-02-15','2026-08-15',22000.00,'Landing gear maintenance'),
('M003','A003','2026-03-20','2026-09-20',12000.00,'General aircraft check'),
('M004','A004','2026-04-05','2026-10-05',18000.00,'Electrical inspection'),
('M005','A005','2026-05-12','2026-11-12',9000.00,'Routine maintenance');


-- Creating Foreign Keys --

ALTER TABLE Flight
ADD CONSTRAINT FK_Flight_Aircraft
FOREIGN KEY (AircraftID)
REFERENCES Aircraft(AircraftID);

ALTER TABLE Flight
ADD CONSTRAINT FK_Flight_DepartureAirport
FOREIGN KEY (DepartureAirportID)
REFERENCES Airport(AirportID);

ALTER TABLE Flight
ADD CONSTRAINT FK_Flight_ArrivalAirport
FOREIGN KEY (ArrivalAirportID)
REFERENCES Airport(AirportID);

ALTER TABLE Baggage
ADD CONSTRAINT FK_Baggage_Passenger
FOREIGN KEY (PassengerID)
REFERENCES Passenger(PassengerID);

ALTER TABLE Reservation
ADD CONSTRAINT FK_Reservation_Passenger
FOREIGN KEY (PassengerID)
REFERENCES Passenger(PassengerID);

ALTER TABLE Reservation
ADD CONSTRAINT FK_Reservation_Flight
FOREIGN KEY (FlightID)
REFERENCES Flight(FlightID);

ALTER TABLE Ticket
ADD CONSTRAINT FK_Ticket_Reservation
FOREIGN KEY (ReservationID)
REFERENCES Reservation(ReservationID);

ALTER TABLE Payment
ADD CONSTRAINT FK_Payment_Ticket
FOREIGN KEY (TicketNo)
REFERENCES Ticket(TicketNo);

ALTER TABLE Maintenance
ADD CONSTRAINT FK_Maintenance_Aircraft
FOREIGN KEY (AircraftID)
REFERENCES Aircraft(AircraftID);


-- Create FlightEmployee Table --

CREATE TABLE FlightEmployee (
    FlightID VARCHAR(10),
    EmployeeID VARCHAR(10),
    PRIMARY KEY (FlightID, EmployeeID),
    CONSTRAINT FK_FlightEmployee_Flight
        FOREIGN KEY (FlightID) REFERENCES Flight(FlightID),
    CONSTRAINT FK_FlightEmployee_Employee
        FOREIGN KEY (EmployeeID) REFERENCES Employee(EmployeeID)
);

INSERT INTO FlightEmployee(FlightID, EmployeeID)
VALUES
('F001', 'E001'),
('F001', 'E002'),
('F001', 'E003'),
('F002', 'E001'),
('F002', 'E004'),
('F003', 'E002'),
('F003', 'E003'),
('F004', 'E001');

-- Insert, Update and Delete --

-- Passenger Table --
-- Insert --
INSERT INTO Passenger
VALUES
('P006', 'Sophia', 'Miller', 'N67890123', 'sophia@email.com', '0781234567', 'Australian', '2001-03-15', 25);
-- Update --
UPDATE Passenger
SET PhoneNo = '0787654321',
    Email = 'olivia.taylor@email.com'
WHERE PassengerID = 'P004';
-- Delete --
DELETE FROM Passenger
WHERE PassengerID = 'P006';

-- AirCraft Table --
-- Insert --
INSERT INTO Aircraft
VALUES('A006', 'A321neo', 'Airbus', 220);
-- Update --
UPDATE Aircraft
SET Capacity = 230
WHERE AircraftID = 'A003';
-- Delete --
DELETE FROM Aircraft
WHERE AircraftID = 'A006';

-- AirPort Table --
-- Insert --
INSERT INTO Airport
VALUES
('AP006', 'Narita International Airport', 'NRT', 'Tokyo', 'Japan', 'UTC+09:00');
-- Update --
UPDATE Airport
SET City = 'Narita'
WHERE AirportID = 'AP006';
-- Delete --
DELETE FROM Airport
WHERE AirportID = 'AP006';

-- Employee Table --
-- Insert --
INSERT INTO Employee
VALUES
('E006', 'Daniel', 'Thomas', 'daniel@airline.com', '0768888888', 'Cabin Crew');
-- Update --
UPDATE Employee
SET Role = 'Senior Cabin Crew'
WHERE EmployeeID = 'E003';
-- Delete --
DELETE FROM Employee
WHERE EmployeeID = 'E006';

-- Flight Table --
-- Insert --
INSERT INTO Flight
VALUES
('F006', 'A001', 'AP001', 'AP003', '2026-08-20', '2026-08-20 10:00:00', 
'2026-08-20 14:30:00', 'G20', 'Scheduled');
-- Update --
UPDATE Flight
SET Status = 'Delayed'
WHERE FlightID = 'F005';
-- Delete --
DELETE FROM Flight
WHERE FlightID = 'F006';

-- Reservation Table --
-- Insert --
INSERT INTO Reservation
VALUES
('R006', 'P001', 'F001', '2026-07-10', '20A',
'Confirmed', 'Online');
-- Update --
UPDATE Reservation
SET SeatNumber = '21B'
WHERE ReservationID = 'R001';
-- Delete --
DELETE FROM Reservation
WHERE ReservationID = 'R006';

-- Ticket Table --
-- Insert --
INSERT INTO Ticket
VALUES
('T006', 'R001', '2026-07-10', 650.00, 'Economy');
-- Update --
UPDATE Ticket
SET Price = 700.00
WHERE TicketNo = 'T002';
-- Delete --
DELETE FROM Ticket
WHERE TicketNo = 'T006';

-- Baggage Table --
-- Insert --
INSERT INTO Baggage
VALUES
('B006', 'P002', 15.50, 'Carry-On');
-- Update --
UPDATE Baggage
SET Weight = 18.60
WHERE BaggageNo = 'B001';
-- Delete --
DELETE FROM Baggage
WHERE BaggageNo = 'B006';

-- Maintenance Table --
-- Insert --
INSERT INTO Maintenance
VALUES
('M006', 'A002', '2026-06-01', '2026-12-01',
20000.00, 'Engine replacement');
-- Update --
UPDATE Maintenance
SET Cost = 21000.00
WHERE MaintenanceID = 'M004';
-- Delete --
DELETE FROM Maintenance
WHERE MaintenanceID = 'M006';

-- Flightemployee Table --
-- Insert --
INSERT INTO FlightEmployee
VALUES ('F005', 'E005');
-- Update --
UPDATE FlightEmployee
SET EmployeeID = 'E004'
WHERE FlightID = 'F005'
AND EmployeeID = 'E005';
-- Delete --
DELETE FROM FlightEmployee
WHERE FlightID = 'F005'
AND EmployeeID = 'E004';

-- Payment Table --
-- Insert --
INSERT INTO Payment
VALUES
('PAY006', 'T001', '2026-07-10', 650.00, 'Credit Card', 'Completed');
-- Update --
UPDATE Payment
SET PaymentMethod = 'Debit Card'
WHERE PaymentID = 'PAY006';
-- Delete --
DELETE FROM Payment
WHERE PaymentID = 'PAY006';





