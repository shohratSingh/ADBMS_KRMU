
USE student_performance_db;

-- =========================================
-- 1. QUERY PERFORMANCE BEFORE INDEXING
-- =========================================

EXPLAIN
SELECT
    s.roll_number,
    s.full_name,
    c.course_name,
    m.total_marks
FROM STUDENT s
JOIN ENROLLMENT e
    ON e.student_id = s.student_id
JOIN COURSE c
    ON c.course_id = e.course_id
JOIN MARKS m
    ON m.enrollment_id = e.enrollment_id
WHERE s.department_id = 1
  AND e.semester_id = 1
ORDER BY m.total_marks DESC;


-- =========================================
-- 2. CREATE INDEXES
-- =========================================

CREATE INDEX idx_student_department
ON STUDENT(department_id);

CREATE INDEX idx_enrollment_student_semester
ON ENROLLMENT(student_id, semester_id);

CREATE INDEX idx_enrollment_course_semester
ON ENROLLMENT(course_id, semester_id);

CREATE INDEX idx_course_department
ON COURSE(department_id);

CREATE INDEX idx_marks_total
ON MARKS(total_marks);


-- =========================================
-- 3. QUERY PERFORMANCE AFTER INDEXING
-- =========================================

EXPLAIN
SELECT
    s.roll_number,
    s.full_name,
    c.course_name,
    m.total_marks
FROM STUDENT s
JOIN ENROLLMENT e
    ON e.student_id = s.student_id
JOIN COURSE c
    ON c.course_id = e.course_id
JOIN MARKS m
    ON m.enrollment_id = e.enrollment_id
WHERE s.department_id = 1
  AND e.semester_id = 1
ORDER BY m.total_marks DESC;


-- =========================================
-- 4. ACTUAL QUERY PERFORMANCE
-- =========================================

EXPLAIN ANALYZE
SELECT
    s.roll_number,
    s.full_name,
    c.course_name,
    m.total_marks
FROM STUDENT s
JOIN ENROLLMENT e
    ON e.student_id = s.student_id
JOIN COURSE c
    ON c.course_id = e.course_id
JOIN MARKS m
    ON m.enrollment_id = e.enrollment_id
WHERE s.department_id = 1
  AND e.semester_id = 1
ORDER BY m.total_marks DESC;


-- =========================================
-- 5. VERIFY CREATED INDEXES
-- =========================================

SHOW INDEX FROM STUDENT;

SHOW INDEX FROM ENROLLMENT;

SHOW INDEX FROM COURSE;

SHOW INDEX FROM MARKS;