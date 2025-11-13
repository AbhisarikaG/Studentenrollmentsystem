# Student Course Enrollment & Performance Tracking System

A comprehensive SQL-based database system for tracking student registrations, course enrollments, and academic performance in educational institutions.

## 📋 Table of Contents

- [Overview](#overview)
- [Database Schema](#database-schema)
- [Features](#features)
- [Installation](#installation)
- [Usage](#usage)
- [Database Structure](#database-structure)
- [Sample Queries](#sample-queries)
- [Reports](#reports)

## 🎯 Overview

This system provides a complete relational database solution for managing:
- Student information and enrollment
- Course catalog and details
- Faculty assignments
- Student grades and performance tracking
- Academic reports and analytics

## 🗄️ Database Schema

The database consists of 6 main tables with proper normalization:

### Tables

1. **Students** - Stores student personal information and enrollment status
2. **Courses** - Contains course details (code, name, department, credits)
3. **Faculty** - Stores faculty member information
4. **Course_Faculty** - Many-to-many relationship between courses and faculty
5. **Enrollments** - Tracks student course enrollments
6. **Grades** - Stores student grades and marks

### Relationships

- Students → Enrollments (One-to-Many)
- Courses → Enrollments (One-to-Many)
- Enrollments → Grades (One-to-Many)
- Courses ↔ Faculty (Many-to-Many via Course_Faculty)

## ✨ Features

- **Normalized Design**: Proper 3NF normalization to eliminate data redundancy
- **Data Integrity**: Primary keys, foreign keys, check constraints, and unique constraints
- **Comprehensive Tracking**: Semester and academic year tracking
- **Performance Optimization**: Indexes on frequently queried columns
- **Flexible Queries**: Support for various reporting requirements

## 🚀 Installation

### Prerequisites

- SQL Server (2012 or later) or compatible database system
- SQL Server Management Studio (SSMS) or any SQL client

### Setup Steps

1. **Create the Database Schema**
   ```sql
   -- Run schema.sql to create all tables
   ```

2. **Insert Sample Data**
   ```sql
   -- Run sample_data.sql to populate tables with test data
   ```

3. **Execute Queries**
   ```sql
   -- Run queries.sql to see example reports
   ```

### Quick Start

```sql
-- 1. Create schema
SOURCE schema.sql;

-- 2. Insert sample data
SOURCE sample_data.sql;

-- 3. Run queries
SOURCE queries.sql;
```

## 📊 Database Structure

### Students Table
- `student_id` (PK, Auto-increment)
- `first_name`, `last_name`
- `email` (Unique)
- `phone`, `date_of_birth`
- `enrollment_date`
- `status` (Active/Inactive/Graduated/Suspended)

### Courses Table
- `course_id` (PK, Auto-increment)
- `course_code` (Unique)
- `course_name`
- `department`
- `credits` (1-6)
- `description`

### Faculty Table
- `faculty_id` (PK, Auto-increment)
- `first_name`, `last_name`
- `email` (Unique)
- `phone`, `department`
- `designation`
- `hire_date`
- `status` (Active/Inactive/Retired)

### Course_Faculty Table
- `course_faculty_id` (PK)
- `course_id` (FK)
- `faculty_id` (FK)
- `semester`, `academic_year`
- Unique constraint on (course_id, faculty_id, semester, academic_year)

### Enrollments Table
- `enrollment_id` (PK, Auto-increment)
- `student_id` (FK)
- `course_id` (FK)
- `enrollment_date`
- `semester`, `academic_year`
- `status` (Enrolled/Completed/Dropped/Withdrawn)
- Unique constraint on (student_id, course_id, semester, academic_year)

### Grades Table
- `grade_id` (PK, Auto-increment)
- `enrollment_id` (FK)
- `marks_obtained` (0-100)
- `total_marks` (default 100)
- `grade` (A/B/C/D/F)
- `semester`, `academic_year`
- `exam_type` (Midterm/Final/Assignment/Project/Quiz)

## 📈 Sample Queries

### 1. Students Enrolled in a Course
```sql
SELECT s.student_id, s.first_name + ' ' + s.last_name AS student_name,
       c.course_code, c.course_name
FROM Students s
INNER JOIN Enrollments e ON s.student_id = e.student_id
INNER JOIN Courses c ON e.course_id = c.course_id
WHERE c.course_code = 'CS101' AND e.status = 'Enrolled';
```

### 2. Total Students Per Course
```sql
SELECT c.course_code, c.course_name,
       COUNT(DISTINCT e.student_id) AS total_students
FROM Courses c
LEFT JOIN Enrollments e ON c.course_id = e.course_id
GROUP BY c.course_code, c.course_name;
```

### 3. Students Passing/Failing
```sql
-- Passing students (>= 60%)
SELECT s.first_name + ' ' + s.last_name AS student_name,
       c.course_code, g.marks_obtained, g.grade
FROM Students s
INNER JOIN Enrollments e ON s.student_id = e.student_id
INNER JOIN Courses c ON e.course_id = c.course_id
INNER JOIN Grades g ON e.enrollment_id = g.enrollment_id
WHERE (g.marks_obtained / g.total_marks * 100) >= 60;
```

### 4. Highest/Lowest Marks
```sql
-- Highest marks per course
SELECT c.course_code, MAX(g.marks_obtained) AS highest_marks
FROM Courses c
INNER JOIN Enrollments e ON c.course_id = e.course_id
INNER JOIN Grades g ON e.enrollment_id = g.enrollment_id
GROUP BY c.course_code;
```

### 5. Average Grades
```sql
-- Average marks per course
SELECT c.course_code, AVG(g.marks_obtained) AS average_marks
FROM Courses c
INNER JOIN Enrollments e ON c.course_id = e.course_id
INNER JOIN Grades g ON e.enrollment_id = g.enrollment_id
GROUP BY c.course_code;
```

### 6. Faculty-Course Assignments
```sql
SELECT f.first_name + ' ' + f.last_name AS faculty_name,
       c.course_code, c.course_name, cf.semester, cf.academic_year
FROM Faculty f
INNER JOIN Course_Faculty cf ON f.faculty_id = cf.faculty_id
INNER JOIN Courses c ON cf.course_id = c.course_id;
```

## 📊 Reports

The system supports the following reports:

1. ✅ **Students enrolled in a particular course**
2. ✅ **Total number of students per course**
3. ✅ **Students failing/passing**
4. ✅ **Highest/lowest marks in each course**
5. ✅ **Average grades** (per course, per student, per department)
6. ✅ **Faculty-course assignments**

Additional reports included:
- Student performance summary
- Course enrollment statistics
- Grade distribution per course
- Department-wise performance analysis

## 🔒 Constraints & Validation

- **Primary Keys**: All tables have auto-incrementing primary keys
- **Foreign Keys**: Referential integrity enforced with CASCADE deletes
- **Unique Constraints**: Email addresses, course codes, and enrollment combinations
- **Check Constraints**: 
  - Student/Faculty status values
  - Enrollment status values
  - Grade marks range (0-100)
  - Credits range (1-6)
- **Indexes**: Created on frequently queried columns for performance

## 📝 Notes

- The schema uses SQL Server syntax (IDENTITY for auto-increment, GETDATE() for dates)
- For MySQL, replace `IDENTITY(1,1)` with `AUTO_INCREMENT` and `GETDATE()` with `NOW()`
- For PostgreSQL, replace `IDENTITY(1,1)` with `SERIAL` and `GETDATE()` with `CURRENT_DATE`
- Grade calculation (A/B/C/D/F) is based on percentage:
  - A: 90-100%
  - B: 80-89%
  - C: 70-79%
  - D: 60-69%
  - F: <60%

## 🤝 Contributing

Feel free to extend this system with:
- Additional tables (e.g., Attendance, Assignments)
- Stored procedures for common operations
- Views for complex queries
- Triggers for automatic grade calculation
- User roles and permissions

## 📄 License

This project is provided as-is for educational purposes.

---

**Created for**: Student Course Enrollment & Performance Tracking System (SQL Project)

