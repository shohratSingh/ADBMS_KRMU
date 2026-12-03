# Project guide and viva notes

## Problem statement
Institutions need a central way to maintain student profiles, course enrollment, marks and attendance. This prototype stores structured academic information in MySQL, flexible student feedback in MongoDB, and presents performance summaries through a dashboard.

## Objectives
- Maintain student, department, faculty, course and semester records.
- Record enrollment, marks and attendance.
- Calculate academic performance and attendance percentage.
- Generate department-wise and subject-wise reports.
- Demonstrate relational and NoSQL database use.
- Compare query performance before and after indexing.

## Relationships
- DEPARTMENT 1-to-many STUDENT, FACULTY and COURSE
- STUDENT 1-to-many ENROLLMENT
- COURSE 1-to-many ENROLLMENT
- SEMESTER 1-to-many ENROLLMENT
- ENROLLMENT 1-to-1 MARKS and ATTENDANCE

ENROLLMENT resolves the many-to-many relationship between students and courses for a semester.

## Calculations
Total marks = internal + external (out of 100). Attendance percentage = attended classes / classes held x 100. The demonstration uses 40/100 as pass mark and below 75% attendance as an alert. These are project assumptions, not faculty-prescribed rules.

## Why two databases?
MySQL handles structured records, constraints, foreign keys, joins and transactions. MongoDB stores flexible feedback documents that may contain optional fields such as category, rating, tags or comments.

## Viva / demonstration checklist
1. Explain the ER relationships and primary/foreign keys.
2. Show all eight relational tables and sample records.
3. Run JOIN, GROUP BY and subquery examples.
4. Demonstrate dashboard KPIs and charts.
5. Register a student and verify the MySQL row.
6. Submit feedback and verify the MongoDB document.
7. Run the index benchmark before and after index creation.

## Limitations and future scope
This is an academic prototype with fictional data. Authentication, role-based access, audit logs, bulk imports and deployment can be future enhancements.
