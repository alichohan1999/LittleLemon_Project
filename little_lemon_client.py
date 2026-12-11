import mysql.connector

def main():
    connection = mysql.connector.connect(
        host="localhost",
        user="root",
        password="your_password",
        database="LittleLemonDB"
    )
    cursor = connection.cursor()

    # 1. Call GetMaxQuantity()
    print("--- Calling GetMaxQuantity() ---")
    cursor.execute("CALL GetMaxQuantity()")
    print(cursor.fetchall())

    # 2. Call ManageBooking() - available table, then reserved table
    print("--- Calling ManageBooking('2022-10-10', 6) [Available] ---")
    cursor.execute("CALL ManageBooking('2022-10-10', 6)")
    print(cursor.fetchall())
    connection.commit()

    print("--- Calling ManageBooking('2022-10-10', 5) [Already Reserved] ---")
    cursor.execute("CALL ManageBooking('2022-10-10', 5)")
    print(cursor.fetchall())

    # 3. Call AddBooking(99, 99, 99, '2022-12-10')
    print("--- Calling AddBooking(99, 99, 99, '2022-12-10') ---")
    cursor.execute("CALL AddBooking(99, 99, 99, '2022-12-10')")
    print(cursor.fetchall())
    connection.commit()

    # 4. Call UpdateBooking(99, '2022-01-10')
    print("--- Calling UpdateBooking(99, '2022-01-10') ---")
    cursor.execute("CALL UpdateBooking(99, '2022-01-10')")
    print(cursor.fetchall())
    connection.commit()

    # 5. Call CancelBooking(99)
    print("--- Calling CancelBooking(99) ---")
    cursor.execute("CALL CancelBooking(99)")
    print(cursor.fetchall())
    connection.commit()

    cursor.close()
    connection.close()

if __name__ == "__main__":
    main()
