CREATE DATABASE AirlineManagementSys;
USE AirlineManagementSys;

-- create tables --

CREATE TABLE Passenger (
    PassengerID VARCHAR(10) PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL,
    PassportNo VARCHAR(20) UNIQUE NOT NULL,
    Email VARCHAR(100) UNIQUE NOT NULL,
    PhoneNo VARCHAR(15) NOT NULL,
    Nationality VARCHAR(50) NOT NULL,
    DateOfBirth DATE NOT NULL,
    Age INT NOT NULL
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

-- Sample Data for AirlineManagementSys --

INSERT INTO Passenger
VALUES
('P001','John','Smith','N12345678','johnsmith@email.com','0712345678','American','1995-04-15',31),
('P002','Emma','Wilson','N23456789','emma@email.com','0723456789','British','1998-11-20',27),
('P003','Liam','Brown','N34567890','liam@email.com','0774567890','Canadian','2000-07-08',26),
('P004','Olivia','Taylor','N45678901','olivia@email.com','0765678901','Australian','1997-02-25',29),
('P005','Noah','Davis','N56789012','noah@email.com','0756789012','Sri Lankan','1999-09-30',26),
('P006','Sophia','Miller','N67890123','sophia@email.com','0781234567','Japanese','2001-03-15',25);

INSERT INTO Aircraft
VALUES
('A001','Boeing 737-800','Boeing',189),
('A002','Airbus A320','Airbus',180),
('A003','Boeing 777-300ER','Boeing',396),
('A004','Airbus A330-300','Airbus',277),
('A005','Boeing 787-9 Dreamliner','Boeing',290),
('A006','Airbus A350-900','Airbus',325);

INSERT INTO Airport
VALUES
('AP001','Bandaranaike International Airport','CMB','Katunayake','Sri Lanka','UTC+05:30'),
('AP002','Dubai International Airport','DXB','Dubai','UAE','UTC+04:00'),
('AP003','Heathrow Airport','LHR','London','United Kingdom','UTC+00:00'),
('AP004','John F. Kennedy International Airport','JFK','New York','USA','UTC-05:00'),
('AP005','Changi Airport','SIN','Singapore','Singapore','UTC+08:00'),
('AP006','Narita International Airport','NRT','Tokyo','Japan','UTC+09:00');

INSERT INTO Employee
VALUES
('E001','James','Anderson','james@airline.com','0711111111','Pilot'),
('E002','Sophia','Johnson','sophia@airline.com','0722222222','Co-Pilot'),
('E003','Michael','Brown','michael@airline.com','0733333333','Cabin Crew'),
('E004','Emily','Davis','emily@airline.com','0744444444','Cabin Crew'),
('E005','Daniel','Wilson','daniel@airline.com','0755555555','Ground Staff'),
('E006','Sarah','Taylor','sarah@airline.com','0766666666','Flight Attendant');

INSERT INTO Flight
VALUES
('F001','A001','AP001','AP002','2025-01-10','2025-01-10 08:00:00','2025-01-10 11:30:00','G12','Scheduled'),
('F002','A002','AP002','AP003','2025-01-11','2025-01-11 14:00:00','2025-01-11 19:00:00','G05','Scheduled'),
('F003','A003','AP001','AP004','2025-01-12','2025-01-12 22:00:00','2025-01-13 08:00:00','G20','Delayed'),
('F004','A004','AP003','AP005','2025-01-13','2025-01-13 09:00:00','2025-01-13 23:00:00','G15','Scheduled'),
('F005','A005','AP005','AP006','2025-01-14','2025-01-14 06:00:00','2025-01-14 14:00:00','G08','Scheduled'),
('F006','A006','AP004','AP001','2025-01-15','2025-01-15 17:00:00','2025-01-16 12:00:00','G22','Cancelled');

INSERT INTO Baggage
VALUES
('B001','P001',23.50,'Checked'),
('B002','P002',18.00,'Carry-on'),
('B003','P003',25.00,'Checked'),
('B004','P004',20.30,'Checked'),
('B005','P005',15.75,'Carry-on'),
('B006','P006',22.10,'Checked');

INSERT INTO Reservation
VALUES
('R001','P001','F001','2025-01-05','12A','Confirmed','Online'),
('R002','P002','F002','2025-01-06','14C','Confirmed','Travel Agent'),
('R003','P003','F003','2025-01-07','22B','Confirmed','Online'),
('R004','P004','F004','2025-01-08','5A','Confirmed','Mobile App'),
('R005','P005','F005','2025-01-09','9D','Confirmed','Online'),
('R006','P006','F006','2025-01-10','18F','Cancelled','Travel Agent');


INSERT INTO Ticket
VALUES
('T0001','R001','2025-01-05',450.00,'Economy'),
('T0002','R002','2025-01-06',620.00,'Business'),
('T0003','R003','2025-01-07',380.00,'Economy'),
('T0004','R004','2025-01-08',990.00,'First'),
('T0005','R005','2025-01-09',410.00,'Economy'),
('T0006','R006','2025-01-10',550.00,'Business');

INSERT INTO Payment
VALUES
('PM001','T0001','2025-01-05',450.00,'Credit Card','Completed'),
('PM002','T0002','2025-01-06',620.00,'Debit Card','Completed'),
('PM003','T0003','2025-01-07',380.00,'PayPal','Completed'),
('PM004','T0004','2025-01-08',990.00,'Credit Card','Completed'),
('PM005','T0005','2025-01-09',410.00,'Cash','Completed'),
('PM006','T0006','2025-01-10',550.00,'Credit Card','Refunded');

INSERT INTO Maintenance
VALUES
('M001','A001','2024-12-01','2025-06-01',5000.00,'Routine engine check'),
('M002','A002','2024-11-15','2025-05-15',3200.00,'Landing gear inspection'),
('M003','A003','2024-10-20','2025-04-20',8500.00,'Full overhaul'),
('M004','A004','2024-12-10','2025-06-10',4700.00,'Avionics update'),
('M005','A005','2025-01-02','2025-07-02',6100.00,'Engine and cabin check'),
('M006','A006','2024-09-25','2025-03-25',5300.00,'Tire replacement');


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
('P007','Ava','Robinson','N89012345','ava.robinson@email.com','0793456789','Irish','1994-12-01',31);
-- Update 01 --
UPDATE Passenger 
SET PhoneNo = '0729998888' WHERE PassengerID = 'P002';
-- Update 02 --
UPDATE Passenger 
SET Nationality = 'Chinese' WHERE PassengerID = 'P006';
-- Delete --
DELETE FROM Passenger WHERE PassengerID = 'P003';

 
-- Aircraft Table --
-- Insert -- 
INSERT INTO Aircraft 
VALUES
('A007','Boeing 737 MAX 8','Boeing',210);
-- Update 01 --
UPDATE Aircraft 
SET Capacity = 195 WHERE AircraftID = 'A001';
-- Update 02 --
UPDATE Aircraft 
SET Model = 'Airbus A350-1000' WHERE AircraftID = 'A006';
-- Delete -- 
DELETE FROM Aircraft WHERE AircraftID = 'A003'; 
 
-- Airport Table --
-- Insert -- 
INSERT INTO Airport 
VALUES
('AP007','Sydney Airport','SYD','Sydney','Australia','UTC+11:00');
-- Update 01 --
UPDATE Airport 
SET AirportName = 'Dubai Intl Airport (Terminal 3)' WHERE AirportID = 'AP002';
-- Update 02 --
 UPDATE Airport 
 SET TimeZone = 'UTC+09:30' WHERE AirportID = 'AP005';
-- Delete --
DELETE FROM Airport WHERE AirportID = 'AP007';
 
-- Employee Table --
-- Insert --
INSERT INTO Employee 
VALUES
('E007','Olivia','Martinez','olivia@airline.com','0777777777','Ground Staff');
-- Update 01 --
UPDATE Employee 
SET Role = 'Senior Pilot' WHERE EmployeeID = 'E001';
-- Update 02 --
UPDATE Employee 
SET PhoneNo = '0729990000' WHERE EmployeeID = 'E006';
-- Delete --
DELETE FROM Employee WHERE EmployeeID = 'E004';
 
-- Flight Table --
-- Insert -- 
INSERT INTO Flight 
VALUES
('F007','A002','AP002','AP005','2025-01-16','2025-01-16 10:00:00','2025-01-16 18:00:00','G10','Scheduled');
-- Update 01 --
UPDATE Flight 
SET Status = 'Delayed', GateNo = 'G07' WHERE FlightID = 'F002';
-- Update 02 --
UPDATE Flight 
SET Status = 'Boarding' WHERE FlightID = 'F006';
-- Delete --
DELETE FROM Flight WHERE FlightID = 'F003';

-- Baggage Table --
-- Insert --
INSERT INTO Baggage 
VALUES ('B007','P007',19.90,'Checked');
-- Update 01 --
UPDATE Baggage 
SET Weight = 21.00 WHERE BaggageNo = 'B001';
-- Update 02 --
UPDATE Baggage 
SET Type = 'Fragile' WHERE BaggageNo = 'B006';
-- Delete --
DELETE FROM Baggage 
WHERE BaggageNo = 'B003';

-- Reservation Table --
-- Insert --
INSERT INTO Reservation 
VALUES
('R007','P007','F007','2025-01-11','7C','Confirmed','Online');
-- Update 01 --
UPDATE Reservation 
SET SeatNumber = '14D' WHERE ReservationID = 'R002';
-- Update 02 --
 UPDATE Reservation 
 SET Status = 'Cancelled' WHERE ReservationID = 'R006';
-- Delete --
DELETE FROM Reservation 
WHERE ReservationID = 'R003';

-- Ticket Table --
-- Insert -- 
INSERT INTO Ticket 
VALUES ('T0007','R007','2025-01-11',475.00,'Economy');
-- Update 01 --
UPDATE Ticket 
SET Price = 650.00 WHERE TicketNo = 'T0002';
-- Update 02 --
UPDATE Ticket 
SET TravelClass = 'Business' WHERE TicketNo = 'T0006';
-- Delete --
DELETE FROM Ticket 
WHERE TicketNo = 'T0003';
 
-- Patment Table --
-- Insert -- 
INSERT INTO Payment 
VALUES
('PM007','T0007','2025-01-11',475.00,'Debit Card','Completed');
-- Update 01 --
UPDATE Payment 
SET Amount = 650.00 WHERE PaymentID = 'PM002';
-- Update 02 --
UPDATE Payment 
SET PaymentMethod = 'PayPal' WHERE PaymentID = 'PM006';
-- Delete --
DELETE FROM Payment 
WHERE PaymentID = 'PM003';
 
-- Maintenance Table --
-- Insert --
INSERT INTO Maintenance 
VALUES
('M007','A002','2025-01-20','2025-07-20',3900.00,'Brake system check');
-- Update 01 --
UPDATE Maintenance 
SET Cost = 3500.00 WHERE MaintenanceID = 'M002';
-- Update 02 --
UPDATE Maintenance 
SET Description = 'Full cabin refit' WHERE MaintenanceID = 'M006';
-- Delete --
DELETE FROM Maintenance 
WHERE MaintenanceID = 'M003';
 
-- FlightEmployee Table --
-- Insert --
INSERT INTO FlightEmployee (FlightID, EmployeeID)
VALUES ('F007','E006');
-- Update 01 --
UPDATE FlightEmployee 
SET FlightID = 'F005' WHERE FlightID = 'F001' AND EmployeeID = 'E003';
-- Update 02 --
UPDATE FlightEmployee 
SET EmployeeID = 'E006' WHERE FlightID = 'F003' AND EmployeeID = 'E002';
-- Delete --
DELETE FROM FlightEmployee WHERE FlightID = 'F004' AND EmployeeID = 'E001';
DELETE FROM FlightEmployee WHERE FlightID = 'F003';
DELETE FROM FlightEmployee WHERE EmployeeID = 'E004';

-- Quaries --

-- Simple Queries --

-- 01 - SELECT operation: retrieve Sri Lankan passengers --
SELECT * FROM Passenger
WHERE Nationality = 'Sri Lankan';

-- 02 - PROJECT operation: retrieve only name columns, no filter --
SELECT FirstName, LastName
FROM Employee;

-- 03 - CARTESIAN PRODUCT: every passenger paired with every aircraft --
SELECT p.FirstName, a.Model
FROM Passenger p
CROSS JOIN Aircraft a;

-- 04 - Creating a USER VIEW: scheduled flights --
CREATE OR REPLACE VIEW ScheduledFlights_View AS
SELECT FlightID, FlightDate, Status
FROM Flight
WHERE Status = 'Scheduled';
SELECT * FROM ScheduledFlights_View;

-- 05 - RENAMING operation: aliasing columns with AS --
SELECT FirstName AS GivenName, LastName AS Surname
FROM Passenger;

-- 06 - AGGREGATION function: average ticket price --
SELECT AVG(Price) AS AverageTicketPrice
FROM Ticket;

-- 07 - LIKE keyword: passengers with an email.com address --
SELECT FirstName, LastName, Email
FROM Passenger
WHERE Email LIKE '%email.com';

-- Complex Queries --

-- 01 - UNION: flights departing from OR arriving at CMB --
SELECT f.FlightID, f.FlightDate, f.Status
FROM Flight f
WHERE f.DepartureAirportID = 'AP001'
UNION
SELECT f2.FlightID, f2.FlightDate, f2.Status
FROM Flight f2
WHERE f2.ArrivalAirportID = 'AP001';

-- 02 - INTERSECTION: passengers who have both a reservation and checked baggage --
SELECT r.PassengerID
FROM Reservation r
INTERSECT
SELECT b.PassengerID
FROM Baggage b;

-- 03 - SET DIFFERENCE: Sri Lankan passengers who are NOT Business class holders --
SELECT p.FirstName, p.LastName
FROM Passenger p
WHERE p.Nationality = 'Sri Lankan'
EXCEPT
SELECT p2.FirstName, p2.LastName
FROM Passenger p2
JOIN Reservation r ON p2.PassengerID = r.PassengerID
JOIN Ticket t ON r.ReservationID = t.ReservationID
WHERE t.TravelClass = 'Business';

-- 04 - DIVISION: employees assigned to all Boeing flights --
SELECT e.EmployeeID, e.FirstName, e.LastName
FROM Employee e
WHERE NOT EXISTS (
    SELECT f.FlightID FROM Flight f
    JOIN Aircraft a ON f.AircraftID = a.AircraftID
    WHERE a.Manufacture = 'Boeing'
    AND f.FlightID NOT IN (
        SELECT FlightID FROM FlightEmployee WHERE EmployeeID = e.EmployeeID
    )
);

-- 05 - INNER JOIN view: flight with aircraft model --
CREATE OR REPLACE VIEW InnerJoin_Flight_Aircraft_View AS
SELECT f.FlightID, f.FlightDate, a.Model AS AircraftModel
FROM Flight f
INNER JOIN Aircraft a ON f.AircraftID = a.AircraftID;
SELECT * FROM InnerJoin_Flight_Aircraft_View;

-- 06 - NATURAL JOIN view: flight matched to aircraft on shared AircraftID column --
CREATE OR REPLACE VIEW NaturalJoin_Flight_Aircraft_View AS
SELECT FlightID, FlightDate, Model AS AircraftModel
FROM Flight NATURAL JOIN Aircraft;
SELECT * FROM NaturalJoin_Flight_Aircraft_View;

-- 07 - LEFT OUTER JOIN view: all employees, with flights if assigned --
CREATE OR REPLACE VIEW LeftJoin_Employee_Flight_View AS
SELECT e.EmployeeID, e.FirstName, e.LastName, fe.FlightID
FROM Employee e
LEFT JOIN FlightEmployee fe ON e.EmployeeID = fe.EmployeeID;
SELECT * FROM LeftJoin_Employee_Flight_View;

-- 08 - RIGHT OUTER JOIN view: all flights, with assigned employees if any --
CREATE OR REPLACE VIEW RightJoin_FlightEmployee_Flight_View AS
SELECT f.FlightID, f.FlightDate, fe.EmployeeID
FROM FlightEmployee fe
RIGHT JOIN Flight f ON fe.FlightID = f.FlightID;
SELECT * FROM RightJoin_FlightEmployee_Flight_View;

-- 09 - FULL OUTER JOIN view: passengers and reservations, matched or not --
CREATE OR REPLACE VIEW FullOuterJoin_Passenger_Reservation_View AS
SELECT p.PassengerID, r.ReservationID
FROM Passenger p LEFT JOIN Reservation r ON p.PassengerID = r.PassengerID
UNION
SELECT p.PassengerID, r.ReservationID
FROM Passenger p RIGHT JOIN Reservation r ON p.PassengerID = r.PassengerID;
SELECT * FROM FullOuterJoin_Passenger_Reservation_View;

-- 10 - OUTER UNION view: passengers and employees as one "People" set --
CREATE OR REPLACE VIEW OuterUnion_People_View AS
SELECT PassengerID AS ID, FirstName, 'Passenger' AS Type FROM Passenger
UNION
SELECT EmployeeID AS ID, FirstName, 'Employee' AS Type FROM Employee;
SELECT * FROM OuterUnion_People_View;

-- 11 - Nested query + AGGREGATION: tickets priced above the average ticket price --
SELECT t.TicketNo, t.Price, t.TravelClass
FROM Ticket t
WHERE t.Price > (
    SELECT AVG(t2.Price) FROM Ticket t2
);

-- 12 - Nested query + JOIN: passengers booked on currently scheduled flights --
SELECT p.FirstName, p.LastName, r.FlightID
FROM Passenger p
JOIN Reservation r ON p.PassengerID = r.PassengerID
WHERE r.FlightID IN (
    SELECT f.FlightID FROM Flight f WHERE f.Status = 'Scheduled'
);

-- 13 - Nested query + anti-join (set difference logic): passengers with no reservation at all --
SELECT p.PassengerID, p.FirstName, p.LastName
FROM Passenger p
WHERE NOT EXISTS (
    SELECT 1 FROM Reservation r WHERE r.PassengerID = p.PassengerID
);


-- TUNING --

-- 01 --
-- BEFORE
EXPLAIN FORMAT=TRADITIONAL
SELECT FirstName, LastName FROM Passenger WHERE Nationality = 'Sri Lankan';

-- create index
CREATE INDEX Nationality_Index USING BTREE ON Passenger(Nationality);

-- AFTER
EXPLAIN FORMAT=TRADITIONAL
SELECT FirstName, LastName FROM Passenger WHERE Nationality = 'Sri Lankan';

-- 02 --
-- BEFORE
EXPLAIN FORMAT=TRADITIONAL
SELECT Model, Capacity FROM Aircraft WHERE Capacity > 250;

-- create index
CREATE INDEX Capacity_Index USING BTREE ON Aircraft(Capacity);

-- AFTER
EXPLAIN FORMAT=TRADITIONAL
SELECT Model, Capacity FROM Aircraft WHERE Capacity > 250;

-- 03 --
-- BEFORE
EXPLAIN FORMAT=TRADITIONAL
SELECT TicketNo, Price FROM Ticket
WHERE Price > (SELECT AVG(Price) FROM Ticket);

-- create index
CREATE INDEX Price_Index USING BTREE ON Ticket(Price);

-- AFTER
EXPLAIN FORMAT=TRADITIONAL
SELECT TicketNo, Price FROM Ticket
WHERE Price > (SELECT AVG(Price) FROM Ticket);

-- 04 --
-- BEFORE
EXPLAIN FORMAT=TRADITIONAL
SELECT AircraftID, Cost FROM Maintenance WHERE Cost > 4000;

-- create index
CREATE INDEX Cost_Index USING BTREE ON Maintenance(Cost);

-- AFTER
EXPLAIN FORMAT=TRADITIONAL
SELECT AircraftID, Cost FROM Maintenance WHERE Cost > 4000;

-- 05 --
-- BEFORE
EXPLAIN FORMAT=TRADITIONAL
SELECT BaggageNo, Weight FROM Baggage WHERE Weight > 20;

-- create index
CREATE INDEX Weight_Index USING BTREE ON Baggage(Weight);

-- AFTER
EXPLAIN FORMAT=TRADITIONAL
SELECT BaggageNo, Weight FROM Baggage WHERE Weight > 20;

-- 06 --
-- BEFORE
EXPLAIN FORMAT=TRADITIONAL
SELECT FirstName, LastName FROM Employee WHERE Role = 'Cabin Crew';

-- create index
CREATE INDEX Role_Index USING BTREE ON Employee(Role);

-- AFTER
EXPLAIN FORMAT=TRADITIONAL
SELECT FirstName, LastName FROM Employee WHERE Role = 'Cabin Crew';

-- 07 --
-- BEFORE
EXPLAIN FORMAT=TRADITIONAL
SELECT FlightID, FlightDate FROM Flight WHERE Status = 'Scheduled';

-- create index
CREATE INDEX Status_Index USING BTREE ON Flight(Status);

-- AFTER
EXPLAIN FORMAT=TRADITIONAL
SELECT FlightID, FlightDate FROM Flight WHERE Status = 'Scheduled';

-- 08 --
-- BEFORE
EXPLAIN FORMAT=TRADITIONAL
SELECT FirstName, Email FROM Passenger WHERE Email LIKE '%email.com';

-- create index
CREATE INDEX Email_Index USING BTREE ON Passenger(Email);

-- AFTER
EXPLAIN FORMAT=TRADITIONAL
SELECT FirstName, Email FROM Passenger WHERE Email LIKE '%email.com';

-- 09 --
-- BEFORE (correlated IN subquery)
EXPLAIN FORMAT=TRADITIONAL
SELECT PassengerID FROM Reservation
WHERE PassengerID IN (SELECT PassengerID FROM Baggage);

-- AFTER (rewritten as INTERSECT)
EXPLAIN FORMAT=TRADITIONAL
SELECT PassengerID FROM Reservation
INTERSECT
SELECT PassengerID FROM Baggage;

-- 10 --
-- BEFORE
EXPLAIN FORMAT=TRADITIONAL
SELECT PaymentID, PaymentStatus FROM Payment WHERE PaymentStatus = 'Completed';

-- create index
CREATE INDEX PaymentStatus_Index USING BTREE ON Payment(PaymentStatus);

-- AFTER
EXPLAIN FORMAT=TRADITIONAL
SELECT PaymentID, PaymentStatus FROM Payment WHERE PaymentStatus = 'Completed';