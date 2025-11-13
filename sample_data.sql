-- =====================================================
-- Sample Data for Student Course Enrollment & Performance Tracking System
-- =====================================================

-- Insert Students
INSERT INTO Students (first_name, last_name, email, phone, date_of_birth, enrollment_date, status) VALUES
('John', 'Smith', 'john.smith@university.edu', '555-0101', '2000-05-15', '2022-09-01', 'Active'),
('Emily', 'Johnson', 'emily.johnson@university.edu', '555-0102', '2001-03-22', '2022-09-01', 'Active'),
('Michael', 'Williams', 'michael.williams@university.edu', '555-0103', '1999-11-08', '2021-09-01', 'Active'),
('Sarah', 'Brown', 'sarah.brown@university.edu', '555-0104', '2000-07-30', '2022-09-01', 'Active'),
('David', 'Jones', 'david.jones@university.edu', '555-0105', '2001-01-12', '2023-09-01', 'Active'),
('Jessica', 'Garcia', 'jessica.garcia@university.edu', '555-0106', '2000-09-25', '2022-09-01', 'Active'),
('Christopher', 'Miller', 'christopher.miller@university.edu', '555-0107', '1999-12-18', '2021-09-01', 'Active'),
('Amanda', 'Davis', 'amanda.davis@university.edu', '555-0108', '2001-04-05', '2023-09-01', 'Active'),
('James', 'Rodriguez', 'james.rodriguez@university.edu', '555-0109', '2000-08-14', '2022-09-01', 'Active'),
('Lisa', 'Martinez', 'lisa.martinez@university.edu', '555-0110', '2001-06-20', '2023-09-01', 'Active'),
('Robert', 'Hernandez', 'robert.hernandez@university.edu', '555-0111', '1999-10-03', '2021-09-01', 'Active'),
('Jennifer', 'Lopez', 'jennifer.lopez@university.edu', '555-0112', '2000-02-28', '2022-09-01', 'Active');

-- Insert Courses
INSERT INTO Courses (course_code, course_name, department, credits, description) VALUES
('CS101', 'Introduction to Computer Science', 'Computer Science', 3, 'Fundamentals of programming and computer science concepts'),
('CS201', 'Data Structures and Algorithms', 'Computer Science', 4, 'Advanced data structures and algorithm design'),
('CS301', 'Database Systems', 'Computer Science', 3, 'Relational databases, SQL, and database design'),
('MATH101', 'Calculus I', 'Mathematics', 4, 'Differential and integral calculus'),
('MATH201', 'Linear Algebra', 'Mathematics', 3, 'Vector spaces, matrices, and linear transformations'),
('PHYS101', 'Physics I', 'Physics', 4, 'Mechanics, thermodynamics, and waves'),
('ENG101', 'English Composition', 'English', 3, 'Academic writing and communication skills'),
('HIST101', 'World History', 'History', 3, 'Survey of world history from ancient times to present'),
('CHEM101', 'General Chemistry', 'Chemistry', 4, 'Fundamental principles of chemistry'),
('BIO101', 'Introduction to Biology', 'Biology', 4, 'Cell biology, genetics, and evolution');

-- Insert Faculty
INSERT INTO Faculty (first_name, last_name, email, phone, department, designation, hire_date, status) VALUES
('Dr. Robert', 'Chen', 'robert.chen@university.edu', '555-1001', 'Computer Science', 'Professor', '2010-08-15', 'Active'),
('Dr. Patricia', 'Anderson', 'patricia.anderson@university.edu', '555-1002', 'Computer Science', 'Associate Professor', '2015-01-10', 'Active'),
('Dr. William', 'Taylor', 'william.taylor@university.edu', '555-1003', 'Computer Science', 'Assistant Professor', '2018-09-01', 'Active'),
('Dr. Maria', 'Thomas', 'maria.thomas@university.edu', '555-1004', 'Mathematics', 'Professor', '2008-09-01', 'Active'),
('Dr. Richard', 'Jackson', 'richard.jackson@university.edu', '555-1005', 'Mathematics', 'Associate Professor', '2012-08-20', 'Active'),
('Dr. Susan', 'White', 'susan.white@university.edu', '555-1006', 'Physics', 'Professor', '2009-01-15', 'Active'),
('Dr. Joseph', 'Harris', 'joseph.harris@university.edu', '555-1007', 'English', 'Associate Professor', '2014-08-25', 'Active'),
('Dr. Barbara', 'Martin', 'barbara.martin@university.edu', '555-1008', 'History', 'Professor', '2007-09-01', 'Active'),
('Dr. Thomas', 'Thompson', 'thomas.thompson@university.edu', '555-1009', 'Chemistry', 'Professor', '2011-08-15', 'Active'),
('Dr. Nancy', 'Garcia', 'nancy.garcia@university.edu', '555-1010', 'Biology', 'Associate Professor', '2016-01-10', 'Active');

-- Insert Course-Faculty Assignments
INSERT INTO Course_Faculty (course_id, faculty_id, semester, academic_year) VALUES
(1, 1, 'Fall', '2023-2024'),  -- CS101 - Dr. Chen
(2, 2, 'Fall', '2023-2024'),  -- CS201 - Dr. Anderson
(3, 3, 'Spring', '2023-2024'), -- CS301 - Dr. Taylor
(4, 4, 'Fall', '2023-2024'),  -- MATH101 - Dr. Thomas
(5, 5, 'Spring', '2023-2024'), -- MATH201 - Dr. Jackson
(6, 6, 'Fall', '2023-2024'),  -- PHYS101 - Dr. White
(7, 7, 'Fall', '2023-2024'),  -- ENG101 - Dr. Harris
(8, 8, 'Spring', '2023-2024'), -- HIST101 - Dr. Martin
(9, 9, 'Fall', '2023-2024'),  -- CHEM101 - Dr. Thompson
(10, 10, 'Spring', '2023-2024'), -- BIO101 - Dr. Garcia
(1, 2, 'Spring', '2023-2024'), -- CS101 - Dr. Anderson (different semester)
(2, 1, 'Spring', '2023-2024'); -- CS201 - Dr. Chen (different semester)

-- Insert Enrollments
INSERT INTO Enrollments (student_id, course_id, enrollment_date, semester, academic_year, status) VALUES
-- Fall 2023-2024 Enrollments
(1, 1, '2023-09-01', 'Fall', '2023-2024', 'Enrolled'),  -- John - CS101
(1, 4, '2023-09-01', 'Fall', '2023-2024', 'Enrolled'),  -- John - MATH101
(1, 7, '2023-09-01', 'Fall', '2023-2024', 'Enrolled'),  -- John - ENG101
(2, 1, '2023-09-01', 'Fall', '2023-2024', 'Enrolled'),  -- Emily - CS101
(2, 2, '2023-09-01', 'Fall', '2023-2024', 'Enrolled'),  -- Emily - CS201
(2, 4, '2023-09-01', 'Fall', '2023-2024', 'Enrolled'),  -- Emily - MATH101
(3, 2, '2023-09-01', 'Fall', '2023-2024', 'Enrolled'),  -- Michael - CS201
(3, 3, '2023-09-01', 'Fall', '2023-2024', 'Enrolled'),  -- Michael - CS301
(3, 5, '2023-09-01', 'Fall', '2023-2024', 'Enrolled'),  -- Michael - MATH201
(4, 1, '2023-09-01', 'Fall', '2023-2024', 'Enrolled'),  -- Sarah - CS101
(4, 6, '2023-09-01', 'Fall', '2023-2024', 'Enrolled'),  -- Sarah - PHYS101
(4, 9, '2023-09-01', 'Fall', '2023-2024', 'Enrolled'),  -- Sarah - CHEM101
(5, 1, '2023-09-01', 'Fall', '2023-2024', 'Enrolled'),  -- David - CS101
(5, 4, '2023-09-01', 'Fall', '2023-2024', 'Enrolled'),  -- David - MATH101
(6, 2, '2023-09-01', 'Fall', '2023-2024', 'Enrolled'),  -- Jessica - CS201
(6, 7, '2023-09-01', 'Fall', '2023-2024', 'Enrolled'),  -- Jessica - ENG101
(7, 3, '2023-09-01', 'Fall', '2023-2024', 'Enrolled'),  -- Christopher - CS301
(7, 5, '2023-09-01', 'Fall', '2023-2024', 'Enrolled'),  -- Christopher - MATH201
(8, 1, '2023-09-01', 'Fall', '2023-2024', 'Enrolled'),  -- Amanda - CS101
(8, 10, '2023-09-01', 'Fall', '2023-2024', 'Enrolled'), -- Amanda - BIO101
(9, 2, '2023-09-01', 'Fall', '2023-2024', 'Enrolled'),  -- James - CS201
(9, 6, '2023-09-01', 'Fall', '2023-2024', 'Enrolled'),  -- James - PHYS101
(10, 1, '2023-09-01', 'Fall', '2023-2024', 'Enrolled'), -- Lisa - CS101
(10, 4, '2023-09-01', 'Fall', '2023-2024', 'Enrolled'), -- Lisa - MATH101
(11, 3, '2023-09-01', 'Fall', '2023-2024', 'Enrolled'), -- Robert - CS301
(11, 8, '2023-09-01', 'Fall', '2023-2024', 'Enrolled'), -- Robert - HIST101
(12, 2, '2023-09-01', 'Fall', '2023-2024', 'Enrolled'), -- Jennifer - CS201
(12, 7, '2023-09-01', 'Fall', '2023-2024', 'Enrolled'), -- Jennifer - ENG101
(12, 9, '2023-09-01', 'Fall', '2023-2024', 'Enrolled'); -- Jennifer - CHEM101

-- Insert Grades
INSERT INTO Grades (enrollment_id, marks_obtained, total_marks, grade, semester, academic_year, exam_type) VALUES
-- CS101 Grades (Fall 2023-2024)
(1, 85.5, 100, 'B', 'Fall', '2023-2024', 'Final'),   -- John
(4, 92.0, 100, 'A', 'Fall', '2023-2024', 'Final'),   -- Emily
(10, 78.0, 100, 'C', 'Fall', '2023-2024', 'Final'),  -- Sarah
(13, 65.5, 100, 'D', 'Fall', '2023-2024', 'Final'),  -- David
(18, 88.0, 100, 'B', 'Fall', '2023-2024', 'Final'),  -- Amanda
(22, 95.5, 100, 'A', 'Fall', '2023-2024', 'Final'),  -- Lisa

-- CS201 Grades (Fall 2023-2024)
(5, 90.0, 100, 'A', 'Fall', '2023-2024', 'Final'),   -- Emily
(7, 82.5, 100, 'B', 'Fall', '2023-2024', 'Final'),   -- Michael
(15, 75.0, 100, 'C', 'Fall', '2023-2024', 'Final'),  -- Jessica
(20, 88.5, 100, 'B', 'Fall', '2023-2024', 'Final'),  -- James
(27, 72.0, 100, 'C', 'Fall', '2023-2024', 'Final'),  -- Jennifer

-- CS301 Grades (Fall 2023-2024)
(8, 94.0, 100, 'A', 'Fall', '2023-2024', 'Final'),   -- Michael
(16, 87.5, 100, 'B', 'Fall', '2023-2024', 'Final'),  -- Christopher
(25, 91.0, 100, 'A', 'Fall', '2023-2024', 'Final'),  -- Robert

-- MATH101 Grades (Fall 2023-2024)
(2, 79.0, 100, 'C', 'Fall', '2023-2024', 'Final'),   -- John
(6, 86.5, 100, 'B', 'Fall', '2023-2024', 'Final'),   -- Emily
(14, 58.0, 100, 'F', 'Fall', '2023-2024', 'Final'),  -- David
(23, 92.5, 100, 'A', 'Fall', '2023-2024', 'Final'),  -- Lisa

-- MATH201 Grades (Fall 2023-2024)
(9, 83.0, 100, 'B', 'Fall', '2023-2024', 'Final'),   -- Michael
(17, 76.5, 100, 'C', 'Fall', '2023-2024', 'Final'),  -- Christopher

-- PHYS101 Grades (Fall 2023-2024)
(11, 89.0, 100, 'B', 'Fall', '2023-2024', 'Final'),  -- Sarah
(21, 81.5, 100, 'B', 'Fall', '2023-2024', 'Final'),  -- James

-- ENG101 Grades (Fall 2023-2024)
(3, 93.5, 100, 'A', 'Fall', '2023-2024', 'Final'),   -- John
(16, 88.0, 100, 'B', 'Fall', '2023-2024', 'Final'),  -- Jessica
(28, 85.5, 100, 'B', 'Fall', '2023-2024', 'Final'),  -- Jennifer

-- HIST101 Grades (Fall 2023-2024)
(26, 90.5, 100, 'A', 'Fall', '2023-2024', 'Final'),  -- Robert

-- CHEM101 Grades (Fall 2023-2024)
(12, 77.0, 100, 'C', 'Fall', '2023-2024', 'Final'),  -- Sarah
(29, 68.5, 100, 'D', 'Fall', '2023-2024', 'Final'), -- Jennifer

-- BIO101 Grades (Fall 2023-2024)
(19, 84.0, 100, 'B', 'Fall', '2023-2024', 'Final');  -- Amanda

