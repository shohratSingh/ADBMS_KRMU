
USE student_performance_db;

-- =========================================
-- 1. DEPARTMENT DATA
-- =========================================

INSERT INTO DEPARTMENT (department_id, department_name) VALUES
(1, 'Computer Applications'),
(2, 'Computer Science'),
(3, 'Information Technology');


-- =========================================
-- 2. SEMESTER DATA
-- =========================================

INSERT INTO SEMESTER (semester_id, semester_number, academic_year) VALUES
(1, 1, '2026-2027'),
(2, 2, '2026-2027');


-- =========================================
-- 3. FACULTY DATA
-- =========================================

INSERT INTO FACULTY (faculty_id, faculty_name, email, department_id) VALUES
(1, 'Anita Sharma', 'anita@example.edu', 1),
(2, 'Rahul Verma', 'rahul@example.edu', 1),
(3, 'Neha Gupta', 'neha@example.edu', 2),
(4, 'Aman Khan', 'aman@example.edu', 3);


-- =========================================
-- 4. COURSE DATA
-- =========================================

INSERT INTO COURSE
(course_id, course_code, course_name, credits, department_id, faculty_id)
VALUES
(1, 'ADBMS101', 'Advanced Database Management Systems', 4, 1, 1),
(2, 'PY101', 'Python Programming', 4, 1, 2),
(3, 'AIML101', 'Introduction to AI and ML', 4, 1, 1),
(4, 'OS201', 'Operating Systems', 3, 2, 3),
(5, 'CN301', 'Computer Networks', 3, 3, 4);


-- =========================================
-- 5. STUDENT DATA
-- =========================================

INSERT INTO STUDENT
(student_id, roll_number, full_name, email, gender, admission_date, department_id)
VALUES
(1, 'MCA001', 'Aarav Singh', 'aarav@example.edu', 'Male', '2026-08-01', 1),
(2, 'MCA002', 'Diya Sharma', 'diya@example.edu', 'Female', '2026-08-01', 1),
(3, 'MCA003', 'Kabir Verma', 'kabir@example.edu', 'Male', '2026-08-01', 1),
(4, 'MCA004', 'Ananya Gupta', 'ananya@example.edu', 'Female', '2026-08-01', 1),
(5, 'MCA005', 'Ishaan Khan', 'ishaan@example.edu', 'Male', '2026-08-01', 1),
(6, 'BSC101', 'Meera Joshi', 'meera@example.edu', 'Female', '2026-08-01', 2),
(7, 'BSC102', 'Rohan Das', 'rohan@example.edu', 'Male', '2026-08-01', 2),
(8, 'BCA101', 'Sara Ali', 'sara@example.edu', 'Female', '2026-08-01', 3);


-- =========================================
-- 6. ENROLLMENT DATA
-- =========================================

INSERT INTO ENROLLMENT
(enrollment_id, student_id, course_id, semester_id, enrollment_date)
VALUES
(1, 1, 1, 1, '2026-08-05'),
(2, 1, 2, 1, '2026-08-05'),
(3, 1, 3, 1, '2026-08-05'),

(4, 2, 1, 1, '2026-08-05'),
(5, 2, 2, 1, '2026-08-05'),
(6, 2, 3, 1, '2026-08-05'),

(7, 3, 1, 1, '2026-08-05'),
(8, 3, 2, 1, '2026-08-05'),
(9, 3, 3, 1, '2026-08-05'),

(10, 4, 1, 1, '2026-08-05'),
(11, 4, 2, 1, '2026-08-05'),
(12, 4, 3, 1, '2026-08-05'),

(13, 5, 1, 1, '2026-08-05'),
(14, 5, 2, 1, '2026-08-05'),
(15, 5, 3, 1, '2026-08-05'),

(16, 6, 4, 1, '2026-08-05'),
(17, 7, 4, 1, '2026-08-05'),
(18, 8, 5, 1, '2026-08-05');


-- =========================================
-- 7. MARKS DATA
-- =========================================

INSERT INTO MARKS
(enrollment_id, internal_marks, external_marks)
VALUES
(1, 32, 51),
(2, 35, 54),
(3, 30, 48),
(4, 36, 56),
(5, 38, 55),
(6, 35, 57),
(7, 20, 25),
(8, 24, 30),
(9, 18, 22),
(10, 29, 44),
(11, 31, 46),
(12, 28, 42),
(13, 15, 20),
(14, 18, 25),
(15, 20, 28),
(16, 33, 49),
(17, 27, 40),
(18, 34, 50);


-- =========================================
-- 8. ATTENDANCE DATA
-- =========================================

INSERT INTO ATTENDANCE
(enrollment_id, classes_attended, classes_held)
VALUES
(1, 42, 45),
(2, 40, 45),
(3, 39, 45),
(4, 44, 45),
(5, 43, 45),
(6, 42, 45),
(7, 30, 45),
(8, 32, 45),
(9, 28, 45),
(10, 38, 45),
(11, 36, 45),
(12, 40, 45),
(13, 25, 45),
(14, 29, 45),
(15, 31, 45),
(16, 40, 44),
(17, 35, 44),
(18, 41, 44);


-- =========================================
-- VERIFY INSERTED DATA
-- =========================================

SELECT COUNT(*) AS total_departments FROM DEPARTMENT;
SELECT COUNT(*) AS total_semesters FROM SEMESTER;
SELECT COUNT(*) AS total_faculty FROM FACULTY;
SELECT COUNT(*) AS total_courses FROM COURSE;
SELECT COUNT(*) AS total_students FROM STUDENT;
SELECT COUNT(*) AS total_enrollments FROM ENROLLMENT;
SELECT COUNT(*) AS total_marks_records FROM MARKS;
SELECT COUNT(*) AS total_attendance_records FROM ATTENDANCE;
