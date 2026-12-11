# Little Lemon Database Engineering Capstone

## Project Overview
This repository contains the complete database schema, stored procedures, Python client, ER diagram, and data analysis visualizations for the Little Lemon booking and order management system.

## Contents
- `LittleLemonDB.sql`: MySQL schema (`Customers`, `Bookings`, `MenuItems`, `Menus`, `Staff`, `Orders`), sample data (`Max Quantity = 5`), and stored procedures (`GetMaxQuantity`, `ManageBooking`, `AddBooking`, `UpdateBooking`, `CancelBooking`).
- `little_lemon_client.py`: Python client using `mysql-connector-python` (`cursor.execute()` and `cursor.fetchall()`) to connect to `LittleLemonDB` and execute all stored procedures.
- `LittleLemonDM.png`: Entity-Relationship diagram illustrating table structures and foreign key relationships.
- `Data_Analysis_Charts.png`: Visual analysis of 21,000 Little Lemon orders (Sales by Cuisine, Top Courses, Yearly Sales vs. Profit, Quantity Distribution).

## Setup Instructions
1. Run `LittleLemonDB.sql` in MySQL Workbench or MySQL CLI to create the database, tables, sample data, and stored procedures.
2. Install the MySQL Python connector: `pip install mysql-connector-python`.
3. Update the database credentials in `little_lemon_client.py` and run `python little_lemon_client.py`.
