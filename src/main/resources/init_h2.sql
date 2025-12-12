-- UniManage Pro - H2 Database Schema (Based on original student_info.sql)

-- Students Table
CREATE TABLE IF NOT EXISTS students (
    reg VARCHAR(20) NOT NULL PRIMARY KEY,
    name VARCHAR(50) DEFAULT NULL,
    pass VARCHAR(20) DEFAULT NULL
);

-- Teachers Table
CREATE TABLE IF NOT EXISTS teachers (
    reg VARCHAR(20) NOT NULL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    pass VARCHAR(100) NOT NULL
);

-- Admins Table
CREATE TABLE IF NOT EXISTS admins (
    reg VARCHAR(20) DEFAULT NULL,
    pass VARCHAR(100) DEFAULT NULL
);

-- Courses Table
CREATE TABLE IF NOT EXISTS courses (
    code VARCHAR(10) NOT NULL PRIMARY KEY,
    title VARCHAR(100) NOT NULL,
    credit FLOAT NOT NULL,
    semester INT NOT NULL
);

-- Course Assignments Table (Teacher-Course mapping)
CREATE TABLE IF NOT EXISTS course_assignments (
    id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    course_code VARCHAR(20) DEFAULT NULL,
    teacher_reg VARCHAR(20) DEFAULT NULL,
    FOREIGN KEY (course_code) REFERENCES courses(code),
    FOREIGN KEY (teacher_reg) REFERENCES teachers(reg)
);

-- Course Registration Table (Student-Course enrollment)
CREATE TABLE IF NOT EXISTS course_registration (
    id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    student_reg VARCHAR(20) NOT NULL,
    course_code VARCHAR(20) NOT NULL,
    semester VARCHAR(20) NOT NULL,
    UNIQUE KEY unique_enrollment (student_reg, course_code),
    FOREIGN KEY (student_reg) REFERENCES students(reg),
    FOREIGN KEY (course_code) REFERENCES courses(code)
);

-- Grades Table
CREATE TABLE IF NOT EXISTS grades (
    id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    student_reg VARCHAR(20) NOT NULL,
    course_code VARCHAR(20) NOT NULL,
    grade VARCHAR(5) DEFAULT NULL,
    marks DECIMAL(5,2) DEFAULT NULL,
    submitted_by VARCHAR(20) DEFAULT NULL,
    submitted_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY unique_grade (student_reg, course_code),
    FOREIGN KEY (student_reg) REFERENCES students(reg),
    FOREIGN KEY (course_code) REFERENCES courses(code),
    FOREIGN KEY (submitted_by) REFERENCES teachers(reg)
);

-- Attendance Table
CREATE TABLE IF NOT EXISTS attendance (
    id INT NOT NULL AUTO_INCREMENT PRIMARY KEY,
    student_reg VARCHAR(20) NOT NULL,
    course_code VARCHAR(20) NOT NULL,
    attendance_date DATE NOT NULL,
    status VARCHAR(10) DEFAULT 'present',
    marked_by VARCHAR(20) DEFAULT NULL,
    marked_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (student_reg) REFERENCES students(reg),
    FOREIGN KEY (course_code) REFERENCES courses(code),
    FOREIGN KEY (marked_by) REFERENCES teachers(reg)
);

-- Insert Admin Data
INSERT INTO admins (reg, pass) VALUES 
('admin1', 'adfadfasdfasdf'),
('admin2', 'jlk0p93492j'),
('a01', '1234'),
('admin', 'Admin@123');

-- Insert Teacher Data
INSERT INTO teachers (reg, name, pass) VALUES 
('T001', 'A.K.M Fakhrul Hossain', 'aDDFsd45sf#%a'),
('T002', 'Md. Eamin Rahman', 'Z1^tL5!jFhXB'),
('T003', 'Shadmim Hasan Sifat', 'N9v&bJ3#tWpM'),
('T004', 'Abdullah Al Noman', 'iouowq()*DC'),
('T005', 'Ishtiaque Zahid', 'lkasdf8(&*-84)'),
('t01', 'Test Teacher', '1234');

-- Insert Student Data (subset for testing)
INSERT INTO students (reg, name, pass) VALUES ('2022331004', 'Mehedi Hasan Emon', 'kQ9$zC4@tLmH');
INSERT INTO students (reg, name, pass) VALUES ('2022331022', 'Md Bin Monjur Azmine', 'kM4!pV8@rSzQ');
INSERT INTO students (reg, name, pass) VALUES ('2022331025', 'Ahsan Habib', 'aDDFsd45sf#%a');
INSERT INTO students (reg, name, pass) VALUES ('2022331043', 'MD Monowar Jahan Saif', '1234');
INSERT INTO students (reg, name, pass) VALUES ('2022331007', 'Abdullah Al Saim', '1234');
INSERT INTO students (reg, name, pass) VALUES ('2022331003', 'Robin Dey Rudro', 'R7s*eY1!oVpN');
INSERT INTO students (reg, name, pass) VALUES ('s01', 'Test Student', '1234');

-- Insert Course Data
INSERT INTO courses (code, title, credit, semester) VALUES 
('CSE101', 'Introduction to Programming', 3, 1),
('CSE102', 'Computer Fundamentals', 3, 1),
('CSE103', 'Discrete Mathematics', 3, 1),
('CSE201', 'Data Structures', 3.5, 2),
('CSE202', 'Digital Logic Design', 3, 2),
('CSE203', 'Object-Oriented Programming', 3.5, 2),
('CSE301', 'Database Systems', 3, 3),
('CSE302', 'Computer Architecture', 3, 3),
('CSE303', 'Algorithms', 3.5, 3),
('CSE450', 'Project II', 3, 4),
('CSE451', 'Software Project Management', 3.5, 5),
('CSE453', 'Machine Learning Fundamentals', 3, 2),
('CSE520', 'Computer Graphics', 3, 6);

-- Insert Course Assignments (Teacher-Course mapping)
INSERT INTO course_assignments (course_code, teacher_reg) VALUES 
('CSE101', 'T001'),
('CSE102', 'T003'),
('CSE202', 'T001'),
('CSE450', 'T004'),
('CSE303', 'T002'),
('CSE203', 'T002'),
('CSE302', 'T005'),
('CSE451', 'T005'),
('CSE103', 'T005'),
('CSE201', 'T005'),
('CSE453', 'T001'),
('CSE520', 'T003'),
('CSE101', 't01'),
('CSE201', 't01');

-- Insert Course Registrations (Student enrollments)
INSERT INTO course_registration (student_reg, course_code, semester) VALUES 
('2022331004', 'CSE201', '2'),
('2022331004', 'CSE202', '2'),
('2022331004', 'CSE450', '4'),
('2022331004', 'CSE101', '1'),
('2022331004', 'CSE102', '1'),
('2022331004', 'CSE103', '1'),
('2022331004', 'CSE203', '2'),
('2022331004', 'CSE301', '3'),
('2022331004', 'CSE302', '3'),
('2022331004', 'CSE303', '3'),
('2022331004', 'CSE451', '5'),
('2022331004', 'CSE453', '2'),
('2022331004', 'CSE520', '6'),
('2022331025', 'CSE201', '2'),
('2022331025', 'CSE202', '2'),
('2022331025', 'CSE302', '3'),
('2022331025', 'CSE301', '3'),
('2022331025', 'CSE303', '3'),
('2022331025', 'CSE450', '2'),
('2022331025', 'CSE453', '2'),
('2022331022', 'CSE201', '2'),
('2022331022', 'CSE202', '2'),
('2022331022', 'CSE302', '3'),
('2022331022', 'CSE303', '3'),
('2022331022', 'CSE453', '2'),
('2022331003', 'CSE520', '6'),
('s01', 'CSE101', '1'),
('s01', 'CSE201', '2'),
('2022331022', 'CSE450', '4'),
('2022331022', 'CSE520', '6'),
('2022331003', 'CSE101', '1'),
('2022331003', 'CSE102', '1'),
('2022331003', 'CSE301', '3'),
('2022331003', 'CSE302', '3'),
('2022331003', 'CSE450', '4');
