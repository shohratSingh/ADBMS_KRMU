
from pymongo import MongoClient

def get_mongodb_connection():
    try:
        client = MongoClient(
            "mongodb://localhost:27017/",
            serverSelectionTimeoutMS=5000
        )

        # Check whether MongoDB is running
        client.admin.command("ping")

        db = client["student_performance_db"]
        collection = db["student_feedback"]

        print("MongoDB connected successfully!")

        return collection

    except Exception as e:
        print("MongoDB connection failed:", e)
        return None


if __name__ == "__main__":
    collection = get_mongodb_connection()

    if collection is not None:
        print("Total feedback records:", collection.count_documents({}))
