import os,time
import mysql.connector
from dotenv import load_dotenv
load_dotenv()
conn=mysql.connector.connect(host=os.getenv('MYSQL_HOST','localhost'),port=int(os.getenv('MYSQL_PORT','3306')),user=os.getenv('MYSQL_USER','root'),password=os.getenv('MYSQL_PASSWORD',''),database=os.getenv('MYSQL_DATABASE','student_performance_db'))
sql='''SELECT s.roll_number,s.full_name,c.course_name,m.total_marks FROM STUDENT s JOIN ENROLLMENT e ON e.student_id=s.student_id JOIN COURSE c ON c.course_id=e.course_id JOIN MARKS m ON m.enrollment_id=e.enrollment_id WHERE s.department_id=%s AND e.semester_id=%s ORDER BY m.total_marks DESC'''
try:
    cur=conn.cursor(); cur.execute('EXPLAIN '+sql,(1,1)); print('EXPLAIN plan:'); [print(r) for r in cur.fetchall()]
    times=[]
    for _ in range(30):
        start=time.perf_counter(); cur.execute(sql,(1,1)); cur.fetchall(); times.append((time.perf_counter()-start)*1000)
    print(f'Average of 30 runs: {sum(times)/len(times):.3f} ms')
    print('Run before database/04_indexes.sql, apply that file, then run again.')
    print('The sample dataset is small; use more rows for a meaningful comparison.')
finally: conn.close()
