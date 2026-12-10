import mysql.connector

def main():
    # Connect to MySQL LittleLemonDB
    connection = mysql.connector.connect(
        host="localhost",
        user="root",
        password="your_password",
        database="LittleLemonDB"
    )
    cursor = connection.cursor()

    # 1. Call GetMaxQuantity
    print("--- Calling GetMaxQuantity() ---")
    cursor.callproc("GetMaxQuantity")
    for result in cursor.stored_results():
        print(result.fetchall())

    # 2. Call ManageBooking
    print("--- Calling ManageBooking('2026-10-10', 5) ---")
    cursor.callproc("ManageBooking", ["2026-10-10", 5])
    for result in cursor.stored_results():
        print(result.fetchall())

    # 3. Call AddBooking
    print("--- Calling AddBooking(10, 1, 4, '2026-12-15') ---")
    cursor.callproc("AddBooking", [10, 1, 4, "2026-12-15"])
    connection.commit()
    for result in cursor.stored_results():
        print(result.fetchall())

    # 4. Call UpdateBooking
    print("--- Calling UpdateBooking(10, '2026-12-20') ---")
    cursor.callproc("UpdateBooking", [10, "2026-12-20"])
    connection.commit()
    for result in cursor.stored_results():
        print(result.fetchall())

    # 5. Call CancelBooking
    print("--- Calling CancelBooking(10) ---")
    cursor.callproc("CancelBooking", [10])
    connection.commit()
    for result in cursor.stored_results():
        print(result.fetchall())

    cursor.close()
    connection.close()

if __name__ == "__main__":
    main()
