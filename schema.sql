-- =====================================================
-- Student Course Enrollment & Performance Tracking System
-- Database Schema
-- =====================================================

-- Drop existing tables if they exist (in reverse order of dependencies)
DROP TABLE IF EXISTS Grades;
DROP TABLE IF EXISTS Enrollments;
DROP TABLE IF EXISTS Course_Faculty;
DROP TABLE IF EXISTS Students;
DROP TABLE IF EXISTS Courses;
DROP TABLE IF EXISTS Faculty;

-- =====================================================
-- Table: Students
-- =====================================================
CREATE TABLE Students (
    student_id INT PRIMARY KEY IDENTITY(1,1),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20),
    date_of_birth DATE NOT NULL,
    enrollment_date DATE NOT NULL DEFAULT GETDATE(),
    status VARCHAR(20) DEFAULT 'Active' CHECK (status IN ('Active', 'Inactive', 'Graduated', 'Suspended')),
    created_at DATETIME DEFAULT GETDATE()
);

-- =====================================================
-- Table: Courses
-- =====================================================
CREATE TABLE Courses (
    course_id INT PRIMARY KEY IDENTITY(1,1),
    course_code VARCHAR(20) UNIQUE NOT NULL,
    course_name VARCHAR(100) NOT NULL,
    department VARCHAR(50) NOT NULL,
    credits INT NOT NULL CHECK (credits > 0 AND credits <= 6),
    description TEXT,
    created_at DATETIME DEFAULT GETDATE()
);

-- =====================================================
-- Table: Faculty
-- =====================================================
CREATE TABLE Faculty (
    faculty_id INT PRIMARY KEY IDENTITY(1,1),
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    phone VARCHAR(20),
    department VARCHAR(50) NOT NULL,
    designation VARCHAR(50) DEFAULT 'Professor',
    hire_date DATE NOT NULL,
    status VARCHAR(20) DEFAULT 'Active' CHECK (status IN ('Active', 'Inactive', 'Retired')),
    created_at DATETIME DEFAULT GETDATE()
);

-- =====================================================
-- Table: Course_Faculty (Many-to-Many Relationship)
-- =====================================================
CREATE TABLE Course_Faculty (
    course_faculty_id INT PRIMARY KEY IDENTITY(1,1),
    course_id INT NOT NULL,
    faculty_id INT NOT NULL,
    semester VARCHAR(20) NOT NULL,
    academic_year VARCHAR(10) NOT NULL,
    assigned_date DATE DEFAULT GETDATE(),
    FOREIGN KEY (course_id) REFERENCES Courses(course_id) ON DELETE CASCADE,
    FOREIGN KEY (faculty_id) REFERENCES Faculty(faculty_id) ON DELETE CASCADE,
    UNIQUE(course_id, faculty_id, semester, academic_year)
);

-- =====================================================
-- Table: Enrollments
-- =====================================================
CREATE TABLE Enrollments (
    enrollment_id INT PRIMARY KEY IDENTITY(1,1),
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    enrollment_date DATE NOT NULL DEFAULT GETDATE(),
    semester VARCHAR(20) NOT NULL,
    academic_year VARCHAR(10) NOT NULL,
    status VARCHAR(20) DEFAULT 'Enrolled' CHECK (status IN ('Enrolled', 'Completed', 'Dropped', 'Withdrawn')),
    FOREIGN KEY (student_id) REFERENCES Students(student_id) ON DELETE CASCADE,
    FOREIGN KEY (course_id) REFERENCES Courses(course_id) ON DELETE CASCADE,
    UNIQUE(student_id, course_id, semester, academic_year)
);

-- =====================================================
-- Table: Grades
-- =====================================================
CREATE TABLE Grades (
    grade_id INT PRIMARY KEY IDENTITY(1,1),
    enrollment_id INT NOT NULL,
    marks_obtained DECIMAL(5,2) NOT NULL CHECK (marks_obtained >= 0 AND marks_obtained <= 100),
    total_marks DECIMAL(5,2) DEFAULT 100.00 CHECK (total_marks > 0),
    grade VARCHAR(2),
    semester VARCHAR(20) NOT NULL,
    academic_year VARCHAR(10) NOT NULL,
    exam_type VARCHAR(30) DEFAULT 'Final' CHECK (exam_type IN ('Midterm', 'Final', 'Assignment', 'Project', 'Quiz')),
    recorded_date DATE DEFAULT GETDATE(),
    FOREIGN KEY (enrollment_id) REFERENCES Enrollments(enrollment_id) ON DELETE CASCADE
);

-- =====================================================
-- Indexes for Performance Optimization
-- =====================================================
CREATE INDEX idx_student_email ON Students(email);
CREATE INDEX idx_course_code ON Courses(course_code);
CREATE INDEX idx_faculty_email ON Faculty(email);
CREATE INDEX idx_enrollment_student ON Enrollments(student_id);
CREATE INDEX idx_enrollment_course ON Enrollments(course_id);
CREATE INDEX idx_grade_enrollment ON Grades(enrollment_id);
CREATE INDEX idx_course_faculty_course ON Course_Faculty(course_id);
CREATE INDEX idx_course_faculty_faculty ON Course_Faculty(faculty_id);

-- =====================================================
-- Computed Column: Calculate Grade from Marks
-- =====================================================
-- Note: Grade calculation will be handled in queries or triggers
-- Standard grading: A (90-100), B (80-89), C (70-79), D (60-69), F (<60)

