
USE student_performance_db;

-- =====================================================
-- 1. STUDENT, COURSE, SEMESTER AND MARKS
-- Demonstrates INNER JOIN and LEFT JOIN
-- =====================================================

SELECT
    s.student_id,
    s.roll_number,
    s.full_name,
    c.course_code,
    c.course_name,
    se.semester_number,
    se.academic_year,
    m.internal_marks,
    m.external_marks,
    m.total_marks
FROM STUDENT s
JOIN ENROLLMENT e
    ON s.student_id = e.student_id
JOIN COURSE c
    ON e.course_id = c.course_id
JOIN SEMESTER se
    ON e.semester_id = se.semester_id
LEFT JOIN MARKS m
    ON e.enrollment_id = m.enrollment_id
ORDER BY s.roll_number, c.course_name;


-- =====================================================
-- 2. DEPARTMENT-WISE AVERAGE MARKS
-- Demonstrates JOIN, GROUP BY and AVG
-- =====================================================

SELECT
    d.department_id,
    d.department_name,
    ROUND(AVG(m.total_marks), 2) AS average_marks
FROM DEPARTMENT d
JOIN STUDENT s
    ON d.department_id = s.department_id
JOIN ENROLLMENT e
    ON s.student_id = e.student_id
JOIN MARKS m
    ON e.enrollment_id = m.enrollment_id
GROUP BY d.department_id, d.department_name
ORDER BY average_marks DESC;


-- =====================================================
-- 3. COURSE-WISE PERFORMANCE
-- Demonstrates aggregate functions
-- =====================================================

SELECT
    c.course_id,
    c.course_code,
    c.course_name,
    COUNT(m.marks_id) AS students_evaluated,
    ROUND(AVG(m.total_marks), 2) AS average_marks,
    MAX(m.total_marks) AS highest_marks,
    MIN(m.total_marks) AS lowest_marks
FROM COURSE c
JOIN ENROLLMENT e
    ON c.course_id = e.course_id
LEFT JOIN MARKS m
    ON e.enrollment_id = m.enrollment_id
GROUP BY c.course_id, c.course_code, c.course_name
ORDER BY average_marks DESC;


-- =====================================================
-- 4. SUBQUERY: STUDENTS SCORING BELOW 40
-- IN AT LEAST ONE COURSE
-- =====================================================

SELECT
    s.student_id,
    s.roll_number,
    s.full_name
FROM STUDENT s
WHERE s.student_id IN (
    SELECT e.student_id
    FROM ENROLLMENT e
    JOIN MARKS m
        ON e.enrollment_id = m.enrollment_id
    WHERE m.total_marks < 40
);


-- =====================================================
-- 5. STUDENT ATTENDANCE PERCENTAGE
-- Demonstrates calculated columns and NULLIF
-- =====================================================

SELECT
    s.roll_number,
    s.full_name,
    c.course_name,
    a.classes_attended,
    a.classes_held,
    ROUND(
        100.0 * a.classes_attended /
        NULLIF(a.classes_held, 0), 2
    ) AS attendance_percentage
FROM ATTENDANCE a
JOIN ENROLLMENT e
    ON a.enrollment_id = e.enrollment_id
JOIN STUDENT s
    ON e.student_id = s.student_id
JOIN COURSE c
    ON e.course_id = c.course_id
ORDER BY attendance_percentage DESC;


-- =====================================================
-- 6. STUDENTS WITH ATTENDANCE BELOW 75%
-- =====================================================

SELECT
    s.roll_number,
    s.full_name,
    c.course_name,
    ROUND(
        100.0 * a.classes_attended /
        NULLIF(a.classes_held, 0), 2
    ) AS attendance_percentage
FROM ATTENDANCE a
JOIN ENROLLMENT e
    ON a.enrollment_id = e.enrollment_id
JOIN STUDENT s
    ON e.student_id = s.student_id
JOIN COURSE c
    ON e.course_id = c.course_id
WHERE a.classes_held > 0
AND (100.0 * a.classes_attended / a.classes_held) < 75
ORDER BY attendance_percentage ASC;


-- =====================================================
-- 7. VIEW: STUDENT PERFORMANCE REPORT
-- Combines student, department, course,
-- semester, marks and attendance
-- =====================================================

CREATE OR REPLACE VIEW VW_STUDENT_PERFORMANCE AS
SELECT
    s.student_id,
    s.roll_number,
    s.full_name,
    d.department_name,
    c.course_code,
    c.course_name,
    se.semester_number,
    se.academic_year,
    m.internal_marks,
    m.external_marks,
    m.total_marks,
    ROUND(
        100.0 * a.classes_attended /
        NULLIF(a.classes_held, 0), 2
    ) AS attendance_percentage
FROM STUDENT s
JOIN DEPARTMENT d
    ON s.department_id = d.department_id
JOIN ENROLLMENT e
    ON s.student_id = e.student_id
JOIN COURSE c
    ON e.course_id = c.course_id
JOIN SEMESTER se
    ON e.semester_id = se.semester_id
LEFT JOIN MARKS m
    ON e.enrollment_id = m.enrollment_id
LEFT JOIN ATTENDANCE a
    ON e.enrollment_id = a.enrollment_id;


-- =====================================================
-- 8. VIEW: COURSE PERFORMANCE SUMMARY
-- =====================================================

CREATE OR REPLACE VIEW VW_COURSE_PERFORMANCE AS
SELECT
    c.course_id,
    c.course_code,
    c.course_name,
    COUNT(e.enrollment_id) AS total_enrollments,
    COUNT(m.marks_id) AS students_evaluated,
    ROUND(AVG(m.total_marks), 2) AS average_marks,
    MAX(m.total_marks) AS highest_marks,
    MIN(m.total_marks) AS lowest_marks
FROM COURSE c
JOIN ENROLLMENT e
    ON c.course_id = e.course_id
LEFT JOIN MARKS m
    ON e.enrollment_id = m.enrollment_id
GROUP BY
    c.course_id,
    c.course_code,
    c.course_name;


-- =====================================================
-- 9. DISPLAY STUDENT PERFORMANCE VIEW
-- =====================================================

SELECT *
FROM VW_STUDENT_PERFORMANCE;


-- =====================================================
-- 10. DISPLAY COURSE PERFORMANCE VIEW
-- =====================================================

SELECT *
FROM VW_COURSE_PERFORMANCE;


-- =====================================================
-- 11. DISPLAY ALL CREATED VIEWS
-- =====================================================

SHOW FULL TABLES
WHERE Table_type = 'VIEW';
