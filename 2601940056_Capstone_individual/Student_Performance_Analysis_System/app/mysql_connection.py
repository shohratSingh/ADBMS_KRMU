
import mysql.connector


def get_mysql_connection():
    try:
        connection = mysql.connector.connect(
            host="localhost",
            user="root",
            password="0001",
            database="student_performance_db"
        )

        if connection.is_connected():
            print("MySQL connected successfully!")

        return connection

    except mysql.connector.Error as e:
        print("MySQL connection failed:", e)
        return None


if __name__ == "__main__":

    connection = get_mysql_connection()

    if connection:
        try:
            cursor = connection.cursor()

            cursor.execute("SHOW TABLES")

            print("\nTables in student_performance_db:\n")

            for table in cursor.fetchall():
                print(table[0])

            print("\nMySQL connection test completed!")

        except mysql.connector.Error as e:
            print("Database error:", e)

        finally:
            cursor.close()
            connection.close()
            print("\nMySQL connection closed.")
