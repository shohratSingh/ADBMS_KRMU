
from mysql_connection import get_mysql_connection
from mongodb_connection import get_mongodb_connection


# Test MySQL
print("\n========== MYSQL DATABASE ==========")

mysql_conn = get_mysql_connection()

if mysql_conn:
    cursor = mysql_conn.cursor()

    cursor.execute("SELECT COUNT(*) FROM STUDENT")
    student_count = cursor.fetchone()[0]

    print("Total Students:", student_count)

    cursor.execute("SELECT COUNT(*) FROM COURSE")
    course_count = cursor.fetchone()[0]

    print("Total Courses:", course_count)

    cursor.close()
    mysql_conn.close()


# Test MongoDB
print("\n========== MONGODB DATABASE ==========")

feedback_collection = get_mongodb_connection()

if feedback_collection is not None:
    feedback_count = feedback_collection.count_documents({})

    print("Total Feedback Records:", feedback_count)

    average_rating = list(
        feedback_collection.aggregate([
            {
                "$group": {
                    "_id": None,
                    "average_rating": {"$avg": "$rating"}
                }
            }
        ])
    )

    if average_rating:
        print(
            "Average Feedback Rating:",
            round(average_rating[0]["average_rating"], 2)
        )


print("\n========== TEST COMPLETED ==========")
