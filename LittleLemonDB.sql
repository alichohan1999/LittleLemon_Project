-- Little Lemon Database Schema & Stored Procedures
CREATE DATABASE IF NOT EXISTS LittleLemonDB;
USE LittleLemonDB;

-- 1. Customers Table
CREATE TABLE IF NOT EXISTS Customers (
    CustomerID INT AUTO_INCREMENT PRIMARY KEY,
    FullName VARCHAR(255) NOT NULL,
    ContactNumber VARCHAR(45) NOT NULL,
    Email VARCHAR(255) NOT NULL
);

-- 2. Bookings Table
CREATE TABLE IF NOT EXISTS Bookings (
    BookingID INT AUTO_INCREMENT PRIMARY KEY,
    BookingDate DATE NOT NULL,
    TableNumber INT NOT NULL,
    CustomerID INT NOT NULL,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID) ON DELETE CASCADE
);

-- 3. MenuItems Table
CREATE TABLE IF NOT EXISTS MenuItems (
    MenuItemID INT AUTO_INCREMENT PRIMARY KEY,
    CourseName VARCHAR(100),
    StarterName VARCHAR(100),
    DesertName VARCHAR(100),
    Drink VARCHAR(100),
    Sides VARCHAR(100)
);

-- 4. Menus Table
CREATE TABLE IF NOT EXISTS Menus (
    MenuID INT AUTO_INCREMENT PRIMARY KEY,
    MenuName VARCHAR(100) NOT NULL,
    Cuisine VARCHAR(100) NOT NULL,
    MenuItemID INT NOT NULL,
    FOREIGN KEY (MenuItemID) REFERENCES MenuItems(MenuItemID) ON DELETE CASCADE
);

-- 5. Staff Table
CREATE TABLE IF NOT EXISTS Staff (
    StaffID INT AUTO_INCREMENT PRIMARY KEY,
    FullName VARCHAR(255) NOT NULL,
    Role VARCHAR(100) NOT NULL,
    Salary DECIMAL(10, 2) NOT NULL
);

-- 6. Orders Table
CREATE TABLE IF NOT EXISTS Orders (
    OrderID INT AUTO_INCREMENT PRIMARY KEY,
    OrderDate DATE NOT NULL,
    Quantity INT NOT NULL,
    TotalCost DECIMAL(10, 2) NOT NULL,
    CustomerID INT NOT NULL,
    MenuID INT NOT NULL,
    BookingID INT,
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID) ON DELETE CASCADE,
    FOREIGN KEY (MenuID) REFERENCES Menus(MenuID) ON DELETE CASCADE,
    FOREIGN KEY (BookingID) REFERENCES Bookings(BookingID) ON DELETE SET NULL
);

-- Sample Data
INSERT INTO Customers (FullName, ContactNumber, Email) VALUES
('Laney Fadden', '555-0101', 'laney@example.com'),
('Giacopo Bramich', '555-0102', 'giacopo@example.com'),
('Lia Bonar', '555-0103', 'lia@example.com');

INSERT INTO Bookings (BookingDate, TableNumber, CustomerID) VALUES
('2026-10-10', 5, 1),
('2026-11-12', 3, 2),
('2026-10-11', 2, 3);

-- Stored Procedures
DELIMITER //

-- 1. GetMaxQuantity()
CREATE PROCEDURE GetMaxQuantity()
BEGIN
    SELECT MAX(Quantity) AS "Max Quantity in Order" FROM Orders;
END //

-- 2. ManageBooking()
CREATE PROCEDURE ManageBooking(IN booking_date DATE, IN table_number INT)
BEGIN
    DECLARE table_status VARCHAR(100);
    IF EXISTS (SELECT 1 FROM Bookings WHERE BookingDate = booking_date AND TableNumber = table_number) THEN
        SET table_status = CONCAT('Table ', table_number, ' is already booked');
    ELSE
        SET table_status = CONCAT('Table ', table_number, ' is available');
    END IF;
    SELECT table_status AS "Booking Status";
END //

-- 3. AddBooking()
CREATE PROCEDURE AddBooking(IN booking_id INT, IN customer_id INT, IN table_number INT, IN booking_date DATE)
BEGIN
    INSERT INTO Bookings (BookingID, CustomerID, TableNumber, BookingDate)
    VALUES (booking_id, customer_id, table_number, booking_date);
    SELECT 'New booking added' AS Confirmation;
END //

-- 4. UpdateBooking()
CREATE PROCEDURE UpdateBooking(IN booking_id INT, IN booking_date DATE)
BEGIN
    UPDATE Bookings
    SET BookingDate = booking_date
    WHERE BookingID = booking_id;
    SELECT CONCAT('Booking ', booking_id, ' updated') AS Confirmation;
END //

-- 5. CancelBooking()
CREATE PROCEDURE CancelBooking(IN booking_id INT)
BEGIN
    DELETE FROM Bookings
    WHERE BookingID = booking_id;
    SELECT CONCAT('Booking ', booking_id, ' cancelled') AS Confirmation;
END //

DELIMITER ;
