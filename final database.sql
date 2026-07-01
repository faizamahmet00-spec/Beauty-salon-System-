CREATE DATABASE BeautySalonDB;
go
USE BeautySalonDB;


-- 1. Customers Table
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY IDENTITY(1,1),
    FullName VARCHAR(100) NOT NULL,
    Phone VARCHAR(20) NOT NULL,
    Email VARCHAR(100)
);

CREATE TABLE Staff (
    StaffID INT PRIMARY KEY IDENTITY(1,1),
    FullName VARCHAR(100) NOT NULL,
    Position VARCHAR(50) NOT NULL,
    Phone VARCHAR(20) NOT NULL
);

-- Users Table (login credentials for Staff)
CREATE TABLE Users (
    UserID INT PRIMARY KEY IDENTITY(1,1),
    StaffID INT NOT NULL,
    Username VARCHAR(50) NOT NULL UNIQUE,
    PasswordHash VARCHAR(255) NOT NULL,
    Role VARCHAR(20) DEFAULT 'Staff',
    CreatedAt DATETIME DEFAULT GETDATE(),
 
    FOREIGN KEY (StaffID) REFERENCES Staff(StaffID)
);



-- 3. Services Table
CREATE TABLE Services (
    ServiceID INT PRIMARY KEY IDENTITY(1,1),
    ServiceName VARCHAR(100) NOT NULL,
    Price DECIMAL(10,2) NOT NULL,
    Duration INT NOT NULL
);

-- 4. Appointments Table
CREATE TABLE Appointments (
    AppointmentID INT PRIMARY KEY IDENTITY(1,1),
    CustomerID INT NOT NULL,
    StaffID INT NOT NULL,
    ServiceID INT NOT NULL,
    AppointmentDate DATE NOT NULL,
    AppointmentTime TIME NOT NULL,
    Status VARCHAR(20) DEFAULT 'Pending',

    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID),
    FOREIGN KEY (StaffID) REFERENCES Staff(StaffID),
    FOREIGN KEY (ServiceID) REFERENCES Services(ServiceID)
);


-- Sample Data

INSERT INTO Customers (FullName, Phone, Email)
VALUES
('Aisha Muse', '0612345678', 'amina@gmail.com'),
('Faaiza Updy', '0619876543', 'fadumo@gmail.com');

INSERT INTO Staff (FullName, Position, Phone)
VALUES
('Farhaan Osman', 'Hair Stylist', '0611111111'),
('Ridwaan Ahmed', 'Makeup Artist', '0612222222');


INSERT INTO Users (StaffID, Username, PasswordHash, Role)
VALUES
(1, 'Estella', '12345', 'Staff'),
(2, 'Arwa', '54321', 'Staff');


INSERT INTO Services (ServiceName, Price, Duration)
VALUES
('Hair Cut', 15.00, 30),
('Makeup', 25.00, 60);

INSERT INTO Appointments
(CustomerID, StaffID, ServiceID, AppointmentDate, AppointmentTime, Status)
VALUES
(1, 1, 1, '2026-06-20', '10:00:00', 'Completed'),
(2, 2, 2, '2026-06-21', '14:00:00', 'Pending');

-- View Data

SELECT * FROM Customers;
SELECT * FROM Staff;
SELECT * FROM Users;
SELECT * FROM Services;
SELECT * FROM Appointments;


SELECT *
FROM Users
WHERE Username = 'Estella'
AND PasswordHash = '12345';


