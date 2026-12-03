import os
import mysql.connector
from dotenv import load_dotenv
from pymongo import MongoClient
load_dotenv()

def connection():
    return mysql.connector.connect(host=os.getenv('MYSQL_HOST','localhost'),port=int(os.getenv('MYSQL_PORT','3306')),user=os.getenv('MYSQL_USER','root'),password=os.getenv('MYSQL_PASSWORD',''),database=os.getenv('MYSQL_DATABASE','student_performance_db'))

def read_df(sql, params=None):
    import pandas as pd
    conn=connection()
    try:
        cur=conn.cursor(dictionary=True); cur.execute(sql,params or ()); return pd.DataFrame(cur.fetchall())
    finally: conn.close()

def execute(sql, params):
    conn=connection()
    try:
        cur=conn.cursor(); cur.execute(sql,params); conn.commit(); return cur.lastrowid
    finally: conn.close()

def feedback_collection():
    client=MongoClient(os.getenv('MONGO_URI','mongodb://localhost:27017/'),serverSelectionTimeoutMS=4000)
    client.admin.command('ping')
    return client[os.getenv('MONGO_DATABASE','student_performance_db')]['student_feedback']
