import streamlit as st
import pandas as pd
import plotly.express as px
from datetime import date
from db import read_df, execute, feedback_collection

st.set_page_config(page_title='Student Performance Analysis',page_icon='🎓',layout='wide')
st.title('🎓 Student Performance Analysis & Management System')
st.caption('Academic records, attendance and performance insights')
try:
    data=read_df('''SELECT s.student_id,s.roll_number,s.full_name,d.department_name,c.course_name,se.semester_number,m.total_marks,ROUND(100*a.classes_attended/NULLIF(a.classes_held,0),2) attendance_pct FROM STUDENT s JOIN DEPARTMENT d ON d.department_id=s.department_id JOIN ENROLLMENT e ON e.student_id=s.student_id JOIN COURSE c ON c.course_id=e.course_id JOIN SEMESTER se ON se.semester_id=e.semester_id LEFT JOIN MARKS m ON m.enrollment_id=e.enrollment_id LEFT JOIN ATTENDANCE a ON a.enrollment_id=e.enrollment_id''')
    students=read_df('SELECT s.student_id,s.roll_number,s.full_name,s.email,s.gender,s.department_id,d.department_name FROM STUDENT s JOIN DEPARTMENT d ON d.department_id=s.department_id ORDER BY s.roll_number')
    depts=read_df('SELECT department_id,department_name FROM DEPARTMENT ORDER BY department_name')
except Exception as err:
    st.error('MySQL connection failed. Start MySQL, execute the schema and seed SQL files, and check your .env settings.')
    st.exception(err); st.stop()

page=st.sidebar.radio('Navigation',['Dashboard','Students','Performance Report','Feedback (MongoDB)','About'])
if page=='Dashboard':
    st.subheader('Academic overview')
    a,b,c,d=st.columns(4)
    a.metric('Total students',students.student_id.nunique())
    b.metric('Average marks',f'{data.total_marks.mean():.1f}/100')
    c.metric('Average attendance',f'{data.attendance_pct.mean():.1f}%')
    d.metric('Pass percentage',f'{data.total_marks.ge(40).mean()*100:.1f}%')
    x,y=st.columns(2)
    with x:
        g=data.groupby('department_name',as_index=False).total_marks.mean()
        st.plotly_chart(px.bar(g,x='department_name',y='total_marks',title='Average marks by department'),use_container_width=True)
    with y:
        g=data.groupby('course_name',as_index=False).total_marks.mean()
        st.plotly_chart(px.bar(g,x='course_name',y='total_marks',title='Average marks by subject'),use_container_width=True)
    st.subheader('Students requiring attention')
    risk=data[(data.total_marks<40)|(data.attendance_pct<75)]
    st.dataframe(risk[['roll_number','full_name','course_name','total_marks','attendance_pct']],use_container_width=True)
    st.plotly_chart(px.histogram(data,x='total_marks',nbins=10,title='Marks distribution'),use_container_width=True)
elif page=='Students':
    st.subheader('Student records')
    term=st.text_input('Search by roll number or name')
    view=students
    if term:
        view=students[students.roll_number.str.contains(term,case=False,na=False)|students.full_name.str.contains(term,case=False,na=False)]
    st.dataframe(view[['roll_number','full_name','email','gender','department_name']],use_container_width=True)
    with st.expander('Register a student'):
        with st.form('register'):
            roll=st.text_input('Roll number'); name=st.text_input('Full name'); email=st.text_input('Email')
            gender=st.selectbox('Gender',['Not specified','Male','Female','Other'])
            dept_map=dict(zip(depts.department_name,depts.department_id)); dept=st.selectbox('Department',list(dept_map))
            admission=st.date_input('Admission date',date.today()); submitted=st.form_submit_button('Save student')
            if submitted:
                if not roll.strip() or not name.strip(): st.warning('Roll number and name are required.')
                else:
                    try:
                        execute('INSERT INTO STUDENT(roll_number,full_name,email,gender,admission_date,department_id) VALUES(%s,%s,%s,%s,%s,%s)',(roll.strip(),name.strip(),email.strip() or None,gender,admission,dept_map[dept]))
                        st.success('Student saved. Refresh the page to see the new record.')
                    except Exception as err: st.error(f'Could not save student: {err}')
elif page=='Performance Report':
    st.subheader('Individual performance')
    choice=st.selectbox('Select student',students.roll_number+' — '+students.full_name); roll=choice.split(' — ')[0]
    report=data[data.roll_number==roll]
    if not report.empty:
        st.metric('Average marks',f'{report.total_marks.mean():.1f}/100'); st.metric('Average attendance',f'{report.attendance_pct.mean():.1f}%')
        st.dataframe(report[['course_name','semester_number','total_marks','attendance_pct']],use_container_width=True)
        st.plotly_chart(px.bar(report,x='course_name',y='total_marks',title=f'Subject marks: {choice}'),use_container_width=True)
    else: st.info('No performance records available.')
elif page=='Feedback (MongoDB)':
    st.subheader('Student feedback')
    st.write('Feedback is stored as a MongoDB document, demonstrating a suitable NoSQL feature.')
    with st.form('feedback'):
        roll=st.text_input('Student roll number'); category=st.selectbox('Category',['Course','Teaching','Infrastructure','Other'])
        rating=st.slider('Rating',1,5,4); message=st.text_area('Feedback message'); sent=st.form_submit_button('Submit feedback')
        if sent:
            if not roll.strip() or not message.strip(): st.warning('Enter roll number and feedback message.')
            else:
                try:
                    result=feedback_collection().insert_one({'roll_number':roll.strip(),'category':category,'rating':rating,'message':message.strip(),'created_at':pd.Timestamp.utcnow().to_pydatetime()})
                    st.success(f'Saved in MongoDB. Document ID: {result.inserted_id}')
                except Exception as err: st.error(f'MongoDB error: {err}')
    if st.button('Show recent feedback'):
        try:
            docs=list(feedback_collection().find({}, {'_id':0}).sort('created_at',-1).limit(20))
            if docs: st.dataframe(pd.DataFrame(docs),use_container_width=True)
            else: st.info('No feedback documents yet.')
        except Exception as err: st.error(f'MongoDB error: {err}')
else:
    st.subheader('About this project')
    st.markdown('**MySQL:** structured student, department, faculty, course, semester, enrollment, marks and attendance records.\n\n**MongoDB:** flexible student feedback documents.\n\n**Sample rules:** pass mark 40/100; attendance warning below 75%. These are illustrative assumptions, not rules stated by the faculty.')
