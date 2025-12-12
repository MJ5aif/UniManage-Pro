-- ========================================
-- Sample Data for UniManage Pro
-- ========================================

USE unimanage_pro;

-- ========================================
-- ADMIN DATA
-- ========================================
-- Password for all users: Admin@123
INSERT INTO admins (username, email, password_hash, full_name, phone) VALUES
('admin', 'admin@unimanage.edu', '$2a$10$rB4JCpVx7dJT8oHnHjXxE.tK5eN4L1vZQZyxJXqYKGmNzM5R7G5Gy', 'System Administrator', '+1234567890'),
('admin2', 'admin2@unimanage.edu', '$2a$10$rB4JCpVx7dJT8oHnHjXxE.tK5eN4L1vZQZyxJXqYKGmNzM5R7G5Gy', 'Assistant Administrator', '+1234567891');

-- ========================================
-- TEACHERS DATA
-- ========================================
-- Password for all teachers: Teacher@123
INSERT INTO teachers (teacher_id, email, password_hash, full_name, phone, department, designation, specialization, joining_date) VALUES
('T001', 'akm.fakhrul@unimanage.edu', '$2a$10$N9qo8uLOickgx2ZMRZoMye7EGgmLvq3QgJy5t5L9h8qH3xKv4K5Fa', 'Dr. A.K.M Fakhrul Hossain', '+1234567892', 'Computer Science', 'Professor', 'Artificial Intelligence, Machine Learning', '2015-01-15'),
('T002', 'eamin.rahman@unimanage.edu', '$2a$10$N9qo8uLOickgx2ZMRZoMye7EGgmLvq3QgJy5t5L9h8qH3xKv4K5Fa', 'Dr. Md. Eamin Rahman', '+1234567893', 'Computer Science', 'Associate Professor', 'Database Systems, Data Mining', '2016-08-20'),
('T003', 'shadmim.sifat@unimanage.edu', '$2a$10$N9qo8uLOickgx2ZMRZoMye7EGgmLvq3QgJy5t5L9h8qH3xKv4K5Fa', 'Shadmim Hasan Sifat', '+1234567894', 'Computer Science', 'Assistant Professor', 'Web Technologies, Software Engineering', '2018-02-10'),
('T004', 'abdullah.noman@unimanage.edu', '$2a$10$N9qo8uLOickgx2ZMRZoMye7EGgmLvq3QgJy5t5L9h8qH3xKv4K5Fa', 'Abdullah Al Noman', '+1234567895', 'Computer Science', 'Lecturer', 'Computer Networks, Cyber Security', '2019-06-15'),
('T005', 'ishtiaque.zahid@unimanage.edu', '$2a$10$N9qo8uLOickgx2ZMRZoMye7EGgmLvq3QgJy5t5L9h8qH3xKv4K5Fa', 'Ishtiaque Zahid', '+1234567896', 'Computer Science', 'Lecturer', 'Computer Graphics, Game Development', '2020-01-05');

-- ========================================
-- STUDENTS DATA
-- ========================================
-- Password for all students: Student@123
INSERT INTO students (student_id, email, password_hash, full_name, date_of_birth, phone, address, enrollment_date, semester) VALUES
('2022331001', 'drubo.roy@student.unimanage.edu', '$2a$10$GH7YQmEWF8K5JYx2Z5fZ7.mN8vL9qR4T6kP3xW2Y5nH7jF8gK9Lm', 'Drubo Roy Bishwas', '2003-05-15', '+1234567900', '123 University Ave, Dhaka', '2022-01-10', 6),
('2022331002', 'sadman.saquib@student.unimanage.edu', '$2a$10$GH7YQmEWF8K5JYx2Z5fZ7.mN8vL9qR4T6kP3xW2Y5nH7jF8gK9Lm', 'Md. Sadman Saquib', '2003-07-22', '+1234567901', '456 College Rd, Dhaka', '2022-01-10', 6),
('2022331003', 'robin.rudro@student.unimanage.edu', '$2a$10$GH7YQmEWF8K5JYx2Z5fZ7.mN8vL9qR4T6kP3xW2Y5nH7jF8gK9Lm', 'Robin Dey Rudro', '2003-03-10', '+1234567902', '789 Campus St, Dhaka', '2022-01-10', 6),
('2022331004', 'mehedi.emon@student.unimanage.edu', '$2a$10$GH7YQmEWF8K5JYx2Z5fZ7.mN8vL9qR4T6kP3xW2Y5nH7jF8gK9Lm', 'Mehedi Hasan Emon', '2003-09-18', '+1234567903', '321 Student Lane, Dhaka', '2022-01-10', 6),
('2022331005', 'nazmul.islam@student.unimanage.edu', '$2a$10$GH7YQmEWF8K5JYx2Z5fZ7.mN8vL9qR4T6kP3xW2Y5nH7jF8gK9Lm', 'Nazmul Islam', '2003-11-25', '+1234567904', '654 Education Blvd, Dhaka', '2022-01-10', 6),
('2022331006', 'hadisur.molla@student.unimanage.edu', '$2a$10$GH7YQmEWF8K5JYx2Z5fZ7.mN8vL9qR4T6kP3xW2Y5nH7jF8gK9Lm', 'Md. Hadisur Rahman Molla', '2003-04-08', '+1234567905', '987 Learning Way, Dhaka', '2022-01-10', 6),
('2022331007', 'abdullah.saim@student.unimanage.edu', '$2a$10$GH7YQmEWF8K5JYx2Z5fZ7.mN8vL9qR4T6kP3xW2Y5nH7jF8gK9Lm', 'MD. Abdullah Al Saim', '2003-06-30', '+1234567906', '147 Scholar St, Dhaka', '2022-01-10', 6),
('2022331008', 'ihfaz.adib@student.unimanage.edu', '$2a$10$GH7YQmEWF8K5JYx2Z5fZ7.mN8vL9qR4T6kP3xW2Y5nH7jF8gK9Lm', 'Ihfaz Ahmed Adib', '2003-08-14', '+1234567907', '258 Knowledge Ave, Dhaka', '2022-01-10', 6),
('2022331009', 'deen.mohammed@student.unimanage.edu', '$2a$10$GH7YQmEWF8K5JYx2Z5fZ7.mN8vL9qR4T6kP3xW2Y5nH7jF8gK9Lm', 'Deen Mohammed', '2003-12-05', '+1234567908', '369 Academic Rd, Dhaka', '2022-01-10', 6),
('2022331010', 'tusher.ahmed@student.unimanage.edu', '$2a$10$GH7YQmEWF8K5JYx2Z5fZ7.mN8vL9qR4T6kP3xW2Y5nH7jF8gK9Lm', 'Tusher Ahmed', '2003-02-20', '+1234567909', '741 Study Lane, Dhaka', '2022-01-10', 6);

-- ========================================
-- COURSES DATA
-- ========================================
INSERT INTO courses (course_code, course_name, description, credits, semester, department) VALUES
-- Semester 1
('CSE101', 'Introduction to Programming', 'Fundamental programming concepts using Python/C', 3.0, 1, 'Computer Science'),
('CSE102', 'Computer Fundamentals', 'Basic computer architecture and organization', 3.0, 1, 'Computer Science'),
('CSE103', 'Discrete Mathematics', 'Mathematical foundations for computer science', 3.0, 1, 'Computer Science'),
('MAT101', 'Calculus I', 'Differential and integral calculus', 3.0, 1, 'Mathematics'),
('ENG101', 'English Composition', 'Academic writing and communication skills', 3.0, 1, 'English'),

-- Semester 2
('CSE201', 'Data Structures', 'Linear and non-linear data structures', 3.5, 2, 'Computer Science'),
('CSE202', 'Digital Logic Design', 'Boolean algebra and digital circuits', 3.0, 2, 'Computer Science'),
('CSE203', 'Object-Oriented Programming', 'OOP concepts using Java/C++', 3.5, 2, 'Computer Science'),
('MAT201', 'Linear Algebra', 'Matrices, vectors, and linear transformations', 3.0, 2, 'Mathematics'),
('PHY201', 'Physics I', 'Mechanics and thermodynamics', 3.0, 2, 'Physics'),

-- Semester 3
('CSE301', 'Database Systems', 'Relational database design and SQL', 3.0, 3, 'Computer Science'),
('CSE302', 'Computer Architecture', 'CPU design and memory organization', 3.0, 3, 'Computer Science'),
('CSE303', 'Algorithms', 'Algorithm design and analysis', 3.5, 3, 'Computer Science'),
('CSE304', 'Operating Systems', 'Process management and file systems', 3.5, 3, 'Computer Science'),

-- Semester 4
('CSE401', 'Software Engineering', 'Software development methodologies', 3.0, 4, 'Computer Science'),
('CSE402', 'Computer Networks', 'Network protocols and architectures', 3.5, 4, 'Computer Science'),
('CSE403', 'Web Technologies', 'HTML, CSS, JavaScript, and frameworks', 3.0, 4, 'Computer Science'),
('CSE404', 'Theory of Computation', 'Automata and formal languages', 3.0, 4, 'Computer Science'),

-- Semester 5
('CSE501', 'Artificial Intelligence', 'AI algorithms and applications', 3.5, 5, 'Computer Science'),
('CSE502', 'Machine Learning', 'ML algorithms and deep learning', 3.5, 5, 'Computer Science'),
('CSE503', 'Compiler Design', 'Lexical analysis and parsing', 3.0, 5, 'Computer Science'),
('CSE504', 'Mobile Application Development', 'Android and iOS development', 3.0, 5, 'Computer Science'),

-- Semester 6
('CSE601', 'Computer Graphics', 'Graphics algorithms and 3D rendering', 3.0, 6, 'Computer Science'),
('CSE602', 'Cyber Security', 'Network security and cryptography', 3.5, 6, 'Computer Science'),
('CSE603', 'Cloud Computing', 'Cloud services and architectures', 3.0, 6, 'Computer Science'),
('CSE604', 'Final Year Project', 'Capstone project', 6.0, 6, 'Computer Science');

-- ========================================
-- COURSE ASSIGNMENTS (Teachers to Courses)
-- ========================================
INSERT INTO course_assignments (teacher_id, course_id, academic_year, section, assigned_date) VALUES
-- Dr. A.K.M Fakhrul - AI and ML courses
(1, 19, '2024-25', 'A', '2024-09-01'),
(1, 20, '2024-25', 'A', '2024-09-01'),
(1, 1, '2024-25', 'A', '2024-09-01'),

-- Dr. Eamin Rahman - Database and Algorithms
(2, 11, '2024-25', 'A', '2024-09-01'),
(2, 13, '2024-25', 'A', '2024-09-01'),
(2, 14, '2024-25', 'A', '2024-09-01'),

-- Shadmim Sifat - Web and Software Engineering
(3, 17, '2024-25', 'A', '2024-09-01'),
(3, 15, '2024-25', 'A', '2024-09-01'),
(3, 2, '2024-25', 'A', '2024-09-01'),

-- Abdullah Noman - Networks and Security
(4, 16, '2024-25', 'A', '2024-09-01'),
(4, 26, '2024-25', 'A', '2024-09-01'),
(4, 3, '2024-25', 'A', '2024-09-01'),

-- Ishtiaque Zahid - Graphics and Mobile Dev
(5, 25, '2024-25', 'A', '2024-09-01'),
(5, 22, '2024-25', 'A', '2024-09-01'),
(5, 12, '2024-25', 'A', '2024-09-01');

-- ========================================
-- ENROLLMENTS (Student Course Registration)
-- ========================================
-- Semester 6 students enrolling in semester 6 courses
INSERT INTO enrollments (student_id, course_id, assignment_id, enrollment_date, academic_year, status) VALUES
-- Student 1 (2022331004) - Mehedi Emon
(4, 25, 13, '2024-09-05', '2024-25', 'enrolled'),
(4, 26, 11, '2024-09-05', '2024-25', 'enrolled'),
(4, 27, 1, '2024-09-05', '2024-25', 'enrolled'),

-- Student 2 (2022331001) - Drubo Roy
(1, 25, 13, '2024-09-05', '2024-25', 'enrolled'),
(1, 26, 11, '2024-09-05', '2024-25', 'enrolled'),
(1, 27, 1, '2024-09-05', '2024-25', 'enrolled'),

-- Student 3 (2022331003) - Robin Rudro
(3, 25, 13, '2024-09-05', '2024-25', 'enrolled'),
(3, 26, 11, '2024-09-05', '2024-25', 'enrolled'),
(3, 22, 14, '2024-09-05', '2024-25', 'enrolled');

-- ========================================
-- SAMPLE GRADES
-- ========================================
-- Add some sample grades for demonstration
INSERT INTO grades (enrollment_id, midterm_marks, final_marks, assignment_marks, attendance_marks, total_marks, letter_grade, grade_point, submitted_by) VALUES
(1, 28.5, 37.0, 18.5, 9.0, 93.0, 'A+', 4.00, 5),
(2, 26.0, 35.0, 17.0, 8.5, 86.5, 'A', 3.75, 4),
(3, 24.5, 33.0, 16.5, 8.0, 82.0, 'A-', 3.50, 1);

-- ========================================
-- SAMPLE ATTENDANCE
-- ========================================
-- Add attendance records for the past 30 days
INSERT INTO attendance (enrollment_id, attendance_date, status, marked_by) VALUES
-- For enrollment 1 (excellent attendance)
(1, DATE_SUB(CURDATE(), INTERVAL 29 DAY), 'present', 5),
(1, DATE_SUB(CURDATE(), INTERVAL 28 DAY), 'present', 5),
(1, DATE_SUB(CURDATE(), INTERVAL 27 DAY), 'present', 5),
(1, DATE_SUB(CURDATE(), INTERVAL 26 DAY), 'present', 5),
(1, DATE_SUB(CURDATE(), INTERVAL 25 DAY), 'present', 5),
(1, DATE_SUB(CURDATE(), INTERVAL 24 DAY), 'late', 5),
(1, DATE_SUB(CURDATE(), INTERVAL 23 DAY), 'present', 5),
(1, DATE_SUB(CURDATE(), INTERVAL 22 DAY), 'present', 5),
(1, DATE_SUB(CURDATE(), INTERVAL 21 DAY), 'present', 5),
(1, DATE_SUB(CURDATE(), INTERVAL 20 DAY), 'present', 5),

-- For enrollment 2 (good attendance)
(2, DATE_SUB(CURDATE(), INTERVAL 29 DAY), 'present', 4),
(2, DATE_SUB(CURDATE(), INTERVAL 28 DAY), 'absent', 4),
(2, DATE_SUB(CURDATE(), INTERVAL 27 DAY), 'present', 4),
(2, DATE_SUB(CURDATE(), INTERVAL 26 DAY), 'present', 4),
(2, DATE_SUB(CURDATE(), INTERVAL 25 DAY), 'late', 4),
(2, DATE_SUB(CURDATE(), INTERVAL 24 DAY), 'present', 4),
(2, DATE_SUB(CURDATE(), INTERVAL 23 DAY), 'present', 4),
(2, DATE_SUB(CURDATE(), INTERVAL 22 DAY), 'present', 4),
(2, DATE_SUB(CURDATE(), INTERVAL 21 DAY), 'absent', 4),
(2, DATE_SUB(CURDATE(), INTERVAL 20 DAY), 'present', 4);

-- ========================================
-- SAMPLE ANNOUNCEMENTS
-- ========================================
INSERT INTO announcements (title, content, author_type, author_id, target_audience, priority) VALUES
('Welcome to Fall 2024 Semester', 'We welcome all students to the new academic year. Classes will begin from September 1st, 2024.', 'admin', 1, 'all', 'high'),
('Midterm Examination Schedule', 'Midterm examinations will be held from October 15-25, 2024. Check your course portals for detailed schedules.', 'admin', 1, 'students', 'high'),
('CSE601 Project Submission', 'Computer Graphics project submissions are due by December 15th. Please submit through the course portal.', 'teacher', 5, 'specific_course', 'medium'),
('Lab Schedule Change', 'Database Systems lab schedule has been modified. New timings: Monday & Wednesday 2-4 PM.', 'teacher', 2, 'specific_course', 'medium'),
('University Fest 2024', 'Annual university fest will be organized in November. Students are encouraged to participate.', 'admin', 1, 'all', 'low');

-- ========================================
-- VERIFICATION QUERIES
-- ========================================

-- Check all tables
SELECT 'Admins' as TableName, COUNT(*) as RecordCount FROM admins
UNION ALL
SELECT 'Students', COUNT(*) FROM students
UNION ALL
SELECT 'Teachers', COUNT(*) FROM teachers
UNION ALL
SELECT 'Courses', COUNT(*) FROM courses
UNION ALL
SELECT 'Course Assignments', COUNT(*) FROM course_assignments
UNION ALL
SELECT 'Enrollments', COUNT(*) FROM enrollments
UNION ALL
SELECT 'Grades', COUNT(*) FROM grades
UNION ALL
SELECT 'Attendance', COUNT(*) FROM attendance
UNION ALL
SELECT 'Announcements', COUNT(*) FROM announcements;

-- Display sample data
SELECT 'Sample Student Data' as Info;
SELECT student_id, full_name, email, semester FROM students LIMIT 5;

SELECT 'Sample Teacher Data' as Info;
SELECT teacher_id, full_name, department, designation FROM teachers LIMIT 5;

SELECT 'Sample Course Data' as Info;
SELECT course_code, course_name, credits, semester FROM courses LIMIT 10;
