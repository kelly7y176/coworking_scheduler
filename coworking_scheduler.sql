-- Create the Database 
-- CREATE DATABASE IF NOT EXISTS coworking_scheduler; 
-- USE coworking_scheduler; 

-- ---------------------------------------------------------
--  DATABASE IMPLEMENTATION 
-- ---------------------------------------------------------

-- 1. Refreshing Environment: Clear old versions to start fresh
DROP TABLE IF EXISTS Reservations; 
DROP TABLE IF EXISTS Customers; 
DROP TABLE IF EXISTS Resources;

-- 2. Create Tables  
CREATE TABLE Resources (
    ResourceID INT AUTO_INCREMENT,
    ResourceName VARCHAR(100),
    ResourceType VARCHAR(50),
    PRIMARY KEY (ResourceID)
);

CREATE TABLE Customers (
    CustomerID INT AUTO_INCREMENT,
    FullName VARCHAR(100),
    Email VARCHAR(100),
    PRIMARY KEY (CustomerID)
);

CREATE TABLE Reservations (
    ReservationID INT AUTO_INCREMENT,
    CustomerID INT,
    ResourceID INT,
    StartTime DATETIME,
    EndTime DATETIME,
    PRIMARY KEY (ReservationID)
);

-- 3. Adding Constraints: Separate ALTER TABLE statements 
ALTER TABLE Reservations 
ADD CONSTRAINT FK_Customer 
FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID);

ALTER TABLE Reservations 
ADD CONSTRAINT FK_Resource 
FOREIGN KEY (ResourceID) REFERENCES Resources(ResourceID);

-- 4. Supplying Data: Demonstrating why a database is required   
-- Resources based on project ideas 
INSERT INTO Resources (ResourceName, ResourceType) VALUES 
('Conference Hall', 'Room'),
('Small Conference Room 1', 'Room'),
('Small Conference Room 2', 'Room'),
('LCD Projector A', 'Equipment'),
('LCD Projector B', 'Equipment'),
('Portable PC 1', 'Equipment'),
('Portable PC 2', 'Equipment');

INSERT INTO Customers (FullName, Email) VALUES 
('Alice Smith', 'alice@email.com'),
('Bob Jones', 'bob@email.com'),
('Charlie Day', 'charlie@email.com'),
('Diana Prince', 'diana@amazon.com');

-- Multiple reservations to show scheduling logic  
INSERT INTO Reservations (CustomerID, ResourceID, StartTime, EndTime) VALUES 
(1, 1, '2024-03-10 13:00:00', '2024-03-10 15:00:00'),
(2, 1, '2024-03-10 16:00:00', '2024-03-10 18:00:00'),
(3, 2, '2024-03-11 09:00:00', '2024-03-11 11:00:00'),
(4, 4, '2024-03-10 13:00:00', '2024-03-10 15:00:00'),
(1, 6, '2024-03-12 10:00:00', '2024-03-12 12:00:00'),
(2, 3, '2024-03-12 14:00:00', '2024-03-12 17:00:00');

-- ---------------------------------------------------------
--  APPLICATION IMPLEMENTATION (10 QUERIES) 
-- ---------------------------------------------------------

-- Q1: Check availability for a specific time (Avoid conflicting use)  
SELECT * FROM Reservations 
WHERE ResourceID = 1 
AND (StartTime < '2024-03-10 17:00:00' AND EndTime > '2024-03-10 13:00:00');

-- Q2: Identify "Top Customers" (Who uses services most?)  
SELECT Customers.FullName, COUNT(Reservations.ReservationID) AS TotalBookings
FROM Customers
JOIN Reservations ON Customers.CustomerID = Reservations.CustomerID
GROUP BY Customers.CustomerID
ORDER BY TotalBookings DESC;

-- Q3: Average hours per booking (Resource utilization)  
SELECT ResourceID, AVG(TIMESTAMPDIFF(HOUR, StartTime, EndTime)) AS AvgHours
FROM Reservations
GROUP BY ResourceID;

-- Q4: Daily Schedule report for management
SELECT Resources.ResourceName, Customers.FullName, StartTime, EndTime
FROM Reservations
JOIN Resources ON Reservations.ResourceID = Resources.ResourceID
JOIN Customers ON Reservations.CustomerID = Customers.CustomerID
WHERE DATE(StartTime) = '2024-03-10';

-- Q5: Find underutilized resources (Never booked)
SELECT ResourceName FROM Resources 
WHERE ResourceID NOT IN (SELECT DISTINCT ResourceID FROM Reservations);

-- Q6: Count of bookings by resource type  
SELECT Resources.ResourceType, COUNT(Reservations.ReservationID) AS BookingCount
FROM Resources
JOIN Reservations ON Resources.ResourceID = Reservations.ResourceID
GROUP BY Resources.ResourceType;

-- Q7: Utilization per month reporting  
SELECT MONTHNAME(StartTime) AS Month, COUNT(*) AS TotalReservations 
FROM Reservations 
GROUP BY Month;

-- Q8: Find next free time for a specific resource  
SELECT MIN(EndTime) AS NextAvailableAfter 
FROM Reservations 
WHERE ResourceID = 1 AND DATE(EndTime) = '2024-03-10';

-- Q9: Total hours used per resource for maintenance planning
SELECT ResourceID, SUM(TIMESTAMPDIFF(HOUR, StartTime, EndTime)) AS TotalHours
FROM Reservations 
GROUP BY ResourceID;


-- Q10: Detect overlapping booking errors (Integrity Check)  
SELECT a.ReservationID AS BookingA, b.ReservationID AS BookingB
FROM Reservations a, Reservations b 
WHERE a.ResourceID = b.ResourceID AND a.ReservationID <> b.ReservationID 
AND a.StartTime < b.EndTime AND a.EndTime > b.StartTime;


