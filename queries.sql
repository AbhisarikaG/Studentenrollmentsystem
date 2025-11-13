-- =====================================================
-- Student Course Enrollment & Performance Tracking System
-- Query Reports
-- =====================================================

-- =====================================================
-- 1. Students Enrolled in a Particular Course
-- =====================================================
-- Query: Get all students enrolled in CS101 (Introduction to Computer Science)
SELECT 
    s.student_id,
    s.first_name + ' ' + s.last_name AS student_name,
    s.email,
    c.course_code,
    c.course_name,
    e.enrollment_date,
    e.semester,
    e.academic_year,
    e.status AS enrollment_status
FROM Students s
INNER JOIN Enrollments e ON s.student_id = e.student_id
INNER JOIN Courses c ON e.course_id = c.course_id
WHERE c.course_code = 'CS101'
    AND e.status = 'Enrolled'
ORDER BY s.last_name, s.first_name;

-- Generic version: Replace 'CS101' with any course code
-- SELECT * FROM (
--     SELECT s.student_id, s.first_name + ' ' + s.last_name AS student_name,
--            c.course_code, c.course_name, e.enrollment_date, e.semester, e.academic_year
--     FROM Students s
--     INNER JOIN Enrollments e ON s.student_id = e.student_id
--     INNER JOIN Courses c ON e.course_id = c.course_id
--     WHERE c.course_code = 'YOUR_COURSE_CODE' AND e.status = 'Enrolled'
-- ) AS result;

-- =====================================================
-- 2. Total Number of Students Per Course
-- =====================================================
SELECT 
    c.course_code,
    c.course_name,
    c.department,
    COUNT(DISTINCT e.student_id) AS total_students,
    COUNT(CASE WHEN e.status = 'Enrolled' THEN 1 END) AS enrolled_students,
    COUNT(CASE WHEN e.status = 'Completed' THEN 1 END) AS completed_students
FROM Courses c
LEFT JOIN Enrollments e ON c.course_id = e.course_id
GROUP BY c.course_id, c.course_code, c.course_name, c.department
ORDER BY total_students DESC, c.course_code;

-- Alternative: Current semester enrollments only
SELECT 
    c.course_code,
    c.course_name,
    COUNT(e.student_id) AS current_enrollments,
    e.semester,
    e.academic_year
FROM Courses c
LEFT JOIN Enrollments e ON c.course_id = e.course_id 
    AND e.semester = 'Fall' 
    AND e.academic_year = '2023-2024'
    AND e.status = 'Enrolled'
GROUP BY c.course_code, c.course_name, e.semester, e.academic_year
ORDER BY current_enrollments DESC;

-- =====================================================
-- 3. Students Failing/Passing
-- =====================================================
-- Students who are Passing (Grade >= 60 or marks >= 60)
SELECT 
    s.student_id,
    s.first_name + ' ' + s.last_name AS student_name,
    c.course_code,
    c.course_name,
    g.marks_obtained,
    g.total_marks,
    CAST((g.marks_obtained / g.total_marks * 100) AS DECIMAL(5,2)) AS percentage,
    g.grade,
    g.semester,
    g.academic_year,
    'Passing' AS status
FROM Students s
INNER JOIN Enrollments e ON s.student_id = e.student_id
INNER JOIN Courses c ON e.course_id = c.course_id
INNER JOIN Grades g ON e.enrollment_id = g.enrollment_id
WHERE (g.marks_obtained / g.total_marks * 100) >= 60
ORDER BY c.course_code, percentage DESC;

-- Students who are Failing (Grade < 60 or marks < 60)
SELECT 
    s.student_id,
    s.first_name + ' ' + s.last_name AS student_name,
    c.course_code,
    c.course_name,
    g.marks_obtained,
    g.total_marks,
    CAST((g.marks_obtained / g.total_marks * 100) AS DECIMAL(5,2)) AS percentage,
    g.grade,
    g.semester,
    g.academic_year,
    'Failing' AS status
FROM Students s
INNER JOIN Enrollments e ON s.student_id = e.student_id
INNER JOIN Courses c ON e.course_id = c.course_id
INNER JOIN Grades g ON e.enrollment_id = g.enrollment_id
WHERE (g.marks_obtained / g.total_marks * 100) < 60
ORDER BY c.course_code, percentage ASC;

-- Combined Pass/Fail Report
SELECT 
    c.course_code,
    c.course_name,
    COUNT(CASE WHEN (g.marks_obtained / g.total_marks * 100) >= 60 THEN 1 END) AS passing_students,
    COUNT(CASE WHEN (g.marks_obtained / g.total_marks * 100) < 60 THEN 1 END) AS failing_students,
    COUNT(g.grade_id) AS total_graded_students,
    CAST(COUNT(CASE WHEN (g.marks_obtained / g.total_marks * 100) >= 60 THEN 1 END) * 100.0 / 
         NULLIF(COUNT(g.grade_id), 0) AS DECIMAL(5,2)) AS pass_percentage
FROM Courses c
LEFT JOIN Enrollments e ON c.course_id = e.course_id
LEFT JOIN Grades g ON e.enrollment_id = g.enrollment_id
GROUP BY c.course_code, c.course_name
HAVING COUNT(g.grade_id) > 0
ORDER BY c.course_code;

-- =====================================================
-- 4. Highest/Lowest Marks in Each Course
-- =====================================================
-- Highest marks in each course
SELECT 
    c.course_code,
    c.course_name,
    s.first_name + ' ' + s.last_name AS student_name,
    g.marks_obtained,
    g.total_marks,
    CAST((g.marks_obtained / g.total_marks * 100) AS DECIMAL(5,2)) AS percentage,
    g.grade,
    g.semester,
    g.academic_year
FROM Courses c
INNER JOIN Enrollments e ON c.course_id = e.course_id
INNER JOIN Grades g ON e.enrollment_id = g.enrollment_id
INNER JOIN Students s ON e.student_id = s.student_id
INNER JOIN (
    SELECT 
        c2.course_id,
        MAX(g2.marks_obtained) AS max_marks
    FROM Courses c2
    INNER JOIN Enrollments e2 ON c2.course_id = e2.course_id
    INNER JOIN Grades g2 ON e2.enrollment_id = g2.enrollment_id
    GROUP BY c2.course_id
) AS max_marks ON c.course_id = max_marks.course_id 
    AND g.marks_obtained = max_marks.max_marks
ORDER BY c.course_code, percentage DESC;

-- Lowest marks in each course
SELECT 
    c.course_code,
    c.course_name,
    s.first_name + ' ' + s.last_name AS student_name,
    g.marks_obtained,
    g.total_marks,
    CAST((g.marks_obtained / g.total_marks * 100) AS DECIMAL(5,2)) AS percentage,
    g.grade,
    g.semester,
    g.academic_year
FROM Courses c
INNER JOIN Enrollments e ON c.course_id = e.course_id
INNER JOIN Grades g ON e.enrollment_id = g.enrollment_id
INNER JOIN Students s ON e.student_id = s.student_id
INNER JOIN (
    SELECT 
        c2.course_id,
        MIN(g2.marks_obtained) AS min_marks
    FROM Courses c2
    INNER JOIN Enrollments e2 ON c2.course_id = e2.course_id
    INNER JOIN Grades g2 ON e2.enrollment_id = g2.enrollment_id
    GROUP BY c2.course_id
) AS min_marks ON c.course_id = min_marks.course_id 
    AND g.marks_obtained = min_marks.min_marks
ORDER BY c.course_code, percentage ASC;

-- Summary: Highest and Lowest marks per course
SELECT 
    c.course_code,
    c.course_name,
    MAX(g.marks_obtained) AS highest_marks,
    MIN(g.marks_obtained) AS lowest_marks,
    CAST(MAX(g.marks_obtained / g.total_marks * 100) AS DECIMAL(5,2)) AS highest_percentage,
    CAST(MIN(g.marks_obtained / g.total_marks * 100) AS DECIMAL(5,2)) AS lowest_percentage,
    MAX(g.marks_obtained) - MIN(g.marks_obtained) AS marks_range
FROM Courses c
INNER JOIN Enrollments e ON c.course_id = e.course_id
INNER JOIN Grades g ON e.enrollment_id = g.enrollment_id
GROUP BY c.course_code, c.course_name
ORDER BY c.course_code;

-- =====================================================
-- 5. Average Grades
-- =====================================================
-- Average marks per course
SELECT 
    c.course_code,
    c.course_name,
    c.department,
    COUNT(g.grade_id) AS number_of_grades,
    CAST(AVG(g.marks_obtained) AS DECIMAL(5,2)) AS average_marks,
    CAST(AVG(g.marks_obtained / g.total_marks * 100) AS DECIMAL(5,2)) AS average_percentage,
    CAST(STDEV(g.marks_obtained) AS DECIMAL(5,2)) AS standard_deviation
FROM Courses c
INNER JOIN Enrollments e ON c.course_id = e.course_id
INNER JOIN Grades g ON e.enrollment_id = g.enrollment_id
GROUP BY c.course_id, c.course_code, c.course_name, c.department
ORDER BY average_percentage DESC;

-- Average marks per student across all courses
SELECT 
    s.student_id,
    s.first_name + ' ' + s.last_name AS student_name,
    COUNT(g.grade_id) AS courses_completed,
    CAST(AVG(g.marks_obtained) AS DECIMAL(5,2)) AS average_marks,
    CAST(AVG(g.marks_obtained / g.total_marks * 100) AS DECIMAL(5,2)) AS average_percentage,
    MAX(g.marks_obtained) AS highest_marks,
    MIN(g.marks_obtained) AS lowest_marks
FROM Students s
INNER JOIN Enrollments e ON s.student_id = e.student_id
INNER JOIN Grades g ON e.enrollment_id = g.enrollment_id
GROUP BY s.student_id, s.first_name, s.last_name
HAVING COUNT(g.grade_id) > 0
ORDER BY average_percentage DESC;

-- Average marks by department
SELECT 
    c.department,
    COUNT(DISTINCT c.course_id) AS number_of_courses,
    COUNT(g.grade_id) AS total_grades,
    CAST(AVG(g.marks_obtained) AS DECIMAL(5,2)) AS department_average_marks,
    CAST(AVG(g.marks_obtained / g.total_marks * 100) AS DECIMAL(5,2)) AS department_average_percentage
FROM Courses c
INNER JOIN Enrollments e ON c.course_id = e.course_id
INNER JOIN Grades g ON e.enrollment_id = g.enrollment_id
GROUP BY c.department
ORDER BY department_average_percentage DESC;

-- =====================================================
-- 6. Faculty-Course Assignments
-- =====================================================
-- All faculty-course assignments
SELECT 
    f.faculty_id,
    f.first_name + ' ' + f.last_name AS faculty_name,
    f.department AS faculty_department,
    f.designation,
    c.course_code,
    c.course_name,
    c.department AS course_department,
    cf.semester,
    cf.academic_year,
    cf.assigned_date
FROM Faculty f
INNER JOIN Course_Faculty cf ON f.faculty_id = cf.faculty_id
INNER JOIN Courses c ON cf.course_id = c.course_id
ORDER BY f.last_name, f.first_name, cf.academic_year, cf.semester, c.course_code;

-- Courses assigned to a specific faculty member
SELECT 
    c.course_code,
    c.course_name,
    c.credits,
    cf.semester,
    cf.academic_year,
    cf.assigned_date
FROM Courses c
INNER JOIN Course_Faculty cf ON c.course_id = cf.course_id
WHERE cf.faculty_id = 1  -- Replace with desired faculty_id
ORDER BY cf.academic_year, cf.semester, c.course_code;

-- Faculty members teaching a specific course
SELECT 
    f.faculty_id,
    f.first_name + ' ' + f.last_name AS faculty_name,
    f.email,
    f.designation,
    cf.semester,
    cf.academic_year,
    cf.assigned_date
FROM Faculty f
INNER JOIN Course_Faculty cf ON f.faculty_id = cf.faculty_id
INNER JOIN Courses c ON cf.course_id = c.course_id
WHERE c.course_code = 'CS101'  -- Replace with desired course code
ORDER BY cf.academic_year, cf.semester;

-- Summary: Number of courses per faculty member
SELECT 
    f.faculty_id,
    f.first_name + ' ' + f.last_name AS faculty_name,
    f.department,
    f.designation,
    COUNT(DISTINCT cf.course_id) AS total_courses_assigned,
    COUNT(cf.course_faculty_id) AS total_assignments
FROM Faculty f
LEFT JOIN Course_Faculty cf ON f.faculty_id = cf.faculty_id
GROUP BY f.faculty_id, f.first_name, f.last_name, f.department, f.designation
ORDER BY total_courses_assigned DESC, f.last_name;

-- =====================================================
-- Additional Useful Queries
-- =====================================================

-- Student Performance Summary (All courses for a student)
SELECT 
    s.student_id,
    s.first_name + ' ' + s.last_name AS student_name,
    c.course_code,
    c.course_name,
    g.marks_obtained,
    CAST((g.marks_obtained / g.total_marks * 100) AS DECIMAL(5,2)) AS percentage,
    g.grade,
    g.semester,
    g.academic_year
FROM Students s
INNER JOIN Enrollments e ON s.student_id = e.student_id
INNER JOIN Courses c ON e.course_id = c.course_id
INNER JOIN Grades g ON e.enrollment_id = g.enrollment_id
WHERE s.student_id = 1  -- Replace with desired student_id
ORDER BY g.academic_year, g.semester, c.course_code;

-- Course Enrollment Statistics
SELECT 
    c.course_code,
    c.course_name,
    COUNT(DISTINCT e.student_id) AS total_enrollments,
    COUNT(DISTINCT CASE WHEN e.status = 'Enrolled' THEN e.student_id END) AS active_enrollments,
    COUNT(DISTINCT g.grade_id) AS students_graded,
    CAST(AVG(g.marks_obtained) AS DECIMAL(5,2)) AS average_marks
FROM Courses c
LEFT JOIN Enrollments e ON c.course_id = e.course_id
LEFT JOIN Grades g ON e.enrollment_id = g.enrollment_id
GROUP BY c.course_id, c.course_code, c.course_name
ORDER BY c.course_code;

-- Grade Distribution per Course
SELECT 
    c.course_code,
    c.course_name,
    g.grade,
    COUNT(*) AS number_of_students,
    CAST(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (PARTITION BY c.course_id) AS DECIMAL(5,2)) AS percentage
FROM Courses c
INNER JOIN Enrollments e ON c.course_id = e.course_id
INNER JOIN Grades g ON e.enrollment_id = g.enrollment_id
GROUP BY c.course_id, c.course_code, c.course_name, g.grade
ORDER BY c.course_code, 
    CASE g.grade
        WHEN 'A' THEN 1
        WHEN 'B' THEN 2
        WHEN 'C' THEN 3
        WHEN 'D' THEN 4
        WHEN 'F' THEN 5
        ELSE 6
    END;

