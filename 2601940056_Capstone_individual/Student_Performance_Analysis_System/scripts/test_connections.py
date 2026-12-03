from app.db import connection, feedback_collection
try:
    c=connection(); q=c.cursor(); q.execute('SELECT DATABASE()'); print('MySQL connected:',q.fetchone()[0]); q.close(); c.close()
except Exception as e: print('MySQL connection failed:',e)
try:
    feedback_collection(); print('MongoDB connected')
except Exception as e: print('MongoDB connection failed:',e)
