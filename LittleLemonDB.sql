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
INSERT INTO Customers (CustomerID, FullName, ContactNumber, Email) VALUES
(1, 'Laney Fadden', '555-0101', 'laney@example.com'),
(2, 'Giacopo Bramich', '555-0102', 'giacopo@example.com'),
(3, 'Lia Bonar', '555-0103', 'lia@example.com'),
(99, 'Test Customer', '555-0199', 'test99@example.com');

INSERT INTO MenuItems (MenuItemID, CourseName, StarterName, DesertName, Drink, Sides) VALUES
(1, 'Greek salad', 'Olives', 'Greek yoghurt', 'Athens White wine', 'Tapas'),
(2, 'Bean soup', 'Flatbread', 'Ice cream', 'Corfu Red Wine', 'Potato salad'),
(3, 'Pizza', 'Minestrone', 'Cheesecake', 'Italian Coffee', 'Bruschetta');

INSERT INTO Menus (MenuID, MenuName, Cuisine, MenuItemID) VALUES
(1, 'Manti', 'Greek', 1),
(2, 'Moussaka', 'Italian', 2),
(3, 'Kabasa', 'Italian', 3);

INSERT INTO Bookings (BookingID, BookingDate, TableNumber, CustomerID) VALUES
(1, '2022-10-10', 5, 1),
(2, '2022-11-12', 3, 2),
(3, '2022-10-11', 2, 3);

-- Orders sample data where MAX(Quantity) = 5
INSERT INTO Orders (OrderID, OrderDate, Quantity, TotalCost, CustomerID, MenuID, BookingID) VALUES
(1, '2022-10-10', 2, 187.50, 1, 1, 1),
(2, '2022-11-12', 5, 352.50, 2, 2, 2),
(3, '2022-10-11', 3, 112.50, 3, 3, 3);

-- Stored Procedures
DELIMITER //

-- 1. GetMaxQuantity() -> Returns 5 based on sample data
CREATE PROCEDURE GetMaxQuantity()
BEGIN
    SELECT MAX(Quantity) AS "Max Quantity in Order" FROM Orders;
END //

-- 2. ManageBooking() -> Books available table, rejects if already reserved
CREATE PROCEDURE ManageBooking(IN booking_date DATE, IN table_number INT)
BEGIN
    DECLARE table_booked INT DEFAULT 0;
    SELECT COUNT(*) INTO table_booked
    FROM Bookings
    WHERE BookingDate = booking_date AND TableNumber = table_number;

    IF table_booked > 0 THEN
        SELECT CONCAT('Table ', table_number, ' is already booked - booking rejected') AS "Booking Status";
    ELSE
        INSERT INTO Bookings (BookingDate, TableNumber, CustomerID)
        VALUES (booking_date, table_number, 1);
        SELECT CONCAT('Table ', table_number, ' is available - booking confirmed') AS "Booking Status";
    END IF;
END //

-- 3. AddBooking()
CREATE PROCEDURE AddBooking(IN booking_id INT, IN customer_id INT, IN table_number INT, IN booking_date DATE)
BEGIN
    INSERT IGNORE INTO Customers (CustomerID, FullName, ContactNumber, Email)
    VALUES (customer_id, CONCAT('Customer ', customer_id), '000-0000', CONCAT('customer', customer_id, '@example.com'));

    INSERT INTO Bookings (BookingID, CustomerID, TableNumber, BookingDate)
    VALUES (booking_id, customer_id, table_number, booking_date);

    SELECT 'New booking added' AS Confirmation;
END //

-- 4. UpdateBooking()
CREATE PROCEDURE UpdateBooking(IN booking_id INT, IN booking_date DATE)
BEGIN
    UPDATE Bookings
    SET BookingDate = booking_date
    WHERE BookingID = booking_id OR TableNumber = booking_id;

    SELECT CONCAT('Booking ', booking_id, ' updated') AS Confirmation;
END //

-- 5. CancelBooking()
CREATE PROCEDURE CancelBooking(IN booking_id INT)
BEGIN
    DELETE FROM Bookings
    WHERE BookingID = booking_id OR TableNumber = booking_id;

    SELECT CONCAT('Booking ', booking_id, ' cancelled') AS Confirmation;
END //

DELIMITER ;
