-- ========================================
-- UniManage Pro Database Schema
-- Advanced University Management System
-- ========================================

-- Create database
DROP DATABASE IF EXISTS unimanage_pro;
CREATE DATABASE unimanage_pro CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE unimanage_pro;

-- ========================================
-- CORE TABLES
-- ========================================

-- Admins Table
CREATE TABLE admins (
    id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    is_active BOOLEAN DEFAULT TRUE,
    last_login TIMESTAMP NULL,
    INDEX idx_username (username),
    INDEX idx_email (email)
) ENGINE=InnoDB;

-- Students Table
CREATE TABLE students (
    id INT PRIMARY KEY AUTO_INCREMENT,
    student_id VARCHAR(20) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    date_of_birth DATE,
    phone VARCHAR(20),
    address TEXT,
    enrollment_date DATE NOT NULL,
    semester INT DEFAULT 1,
    cgpa DECIMAL(3,2) DEFAULT 0.00,
    total_credits INT DEFAULT 0,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    last_login TIMESTAMP NULL,
    INDEX idx_student_id (student_id),
    INDEX idx_email (email),
    INDEX idx_semester (semester)
) ENGINE=InnoDB;

-- Teachers Table
CREATE TABLE teachers (
    id INT PRIMARY KEY AUTO_INCREMENT,
    teacher_id VARCHAR(20) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password_hash VARCHAR(255) NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    phone VARCHAR(20),
    department VARCHAR(100),
    designation VARCHAR(100),
    specialization TEXT,
    joining_date DATE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    last_login TIMESTAMP NULL,
    INDEX idx_teacher_id (teacher_id),
    INDEX idx_email (email),
    INDEX idx_department (department)
) ENGINE=InnoDB;

-- Courses Table
CREATE TABLE courses (
    id INT PRIMARY KEY AUTO_INCREMENT,
    course_code VARCHAR(20) UNIQUE NOT NULL,
    course_name VARCHAR(200) NOT NULL,
    description TEXT,
    credits DECIMAL(3,1) NOT NULL,
    semester INT NOT NULL,
    department VARCHAR(100),
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    INDEX idx_course_code (course_code),
    INDEX idx_semester (semester),
    INDEX idx_department (department)
) ENGINE=InnoDB;

-- ========================================
-- RELATIONSHIP TABLES
-- ========================================

-- Course Assignments (Teacher to Course mapping)
CREATE TABLE course_assignments (
    id INT PRIMARY KEY AUTO_INCREMENT,
    teacher_id INT NOT NULL,
    course_id INT NOT NULL,
    academic_year VARCHAR(10) NOT NULL,
    section VARCHAR(10) DEFAULT 'A',
    assigned_date DATE NOT NULL,
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (teacher_id) REFERENCES teachers(id) ON DELETE CASCADE,
    FOREIGN KEY (course_id) REFERENCES courses(id) ON DELETE CASCADE,
    UNIQUE KEY unique_assignment (teacher_id, course_id, academic_year, section),
    INDEX idx_teacher (teacher_id),
    INDEX idx_course (course_id),
    INDEX idx_academic_year (academic_year)
) ENGINE=InnoDB;

-- Enrollments (Student course registration)
CREATE TABLE enrollments (
    id INT PRIMARY KEY AUTO_INCREMENT,
    student_id INT NOT NULL,
    course_id INT NOT NULL,
    assignment_id INT NOT NULL,
    enrollment_date DATE NOT NULL,
    academic_year VARCHAR(10) NOT NULL,
    status ENUM('enrolled', 'completed', 'dropped', 'failed') DEFAULT 'enrolled',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (student_id) REFERENCES students(id) ON DELETE CASCADE,
    FOREIGN KEY (course_id) REFERENCES courses(id) ON DELETE CASCADE,
    FOREIGN KEY (assignment_id) REFERENCES course_assignments(id) ON DELETE CASCADE,
    UNIQUE KEY unique_enrollment (student_id, course_id, academic_year),
    INDEX idx_student (student_id),
    INDEX idx_course (course_id),
    INDEX idx_status (status)
) ENGINE=InnoDB;

-- ========================================
-- ACADEMIC TABLES
-- ========================================

-- Grades Table
CREATE TABLE grades (
    id INT PRIMARY KEY AUTO_INCREMENT,
    enrollment_id INT NOT NULL,
    midterm_marks DECIMAL(5,2) DEFAULT 0,
    final_marks DECIMAL(5,2) DEFAULT 0,
    assignment_marks DECIMAL(5,2) DEFAULT 0,
    attendance_marks DECIMAL(5,2) DEFAULT 0,
    total_marks DECIMAL(5,2) DEFAULT 0,
    letter_grade VARCHAR(2),
    grade_point DECIMAL(3,2),
    remarks TEXT,
    submitted_by INT,
    submitted_at TIMESTAMP NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (enrollment_id) REFERENCES enrollments(id) ON DELETE CASCADE,
    FOREIGN KEY (submitted_by) REFERENCES teachers(id) ON DELETE SET NULL,
    UNIQUE KEY unique_grade (enrollment_id),
    INDEX idx_enrollment (enrollment_id),
    INDEX idx_letter_grade (letter_grade)
) ENGINE=InnoDB;

-- Attendance Table
CREATE TABLE attendance (
    id INT PRIMARY KEY AUTO_INCREMENT,
    enrollment_id INT NOT NULL,
    attendance_date DATE NOT NULL,
    status ENUM('present', 'absent', 'late', 'excused') DEFAULT 'present',
    remarks TEXT,
    marked_by INT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (enrollment_id) REFERENCES enrollments(id) ON DELETE CASCADE,
    FOREIGN KEY (marked_by) REFERENCES teachers(id) ON DELETE SET NULL,
    UNIQUE KEY unique_attendance (enrollment_id, attendance_date),
    INDEX idx_enrollment (enrollment_id),
    INDEX idx_date (attendance_date),
    INDEX idx_status (status)
) ENGINE=InnoDB;

-- ========================================
-- COMMUNICATION TABLES
-- ========================================

-- Announcements Table
CREATE TABLE announcements (
    id INT PRIMARY KEY AUTO_INCREMENT,
    title VARCHAR(200) NOT NULL,
    content TEXT NOT NULL,
    author_type ENUM('admin', 'teacher') NOT NULL,
    author_id INT NOT NULL,
    target_audience ENUM('all', 'students', 'teachers', 'specific_course') NOT NULL,
    course_id INT NULL,
    priority ENUM('low', 'medium', 'high') DEFAULT 'medium',
    is_active BOOLEAN DEFAULT TRUE,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (course_id) REFERENCES courses(id) ON DELETE CASCADE,
    INDEX idx_target (target_audience),
    INDEX idx_priority (priority),
    INDEX idx_created (created_at)
) ENGINE=InnoDB;

-- ========================================
-- AUDIT TABLES
-- ========================================

-- Activity Logs
CREATE TABLE activity_logs (
    id INT PRIMARY KEY AUTO_INCREMENT,
    user_type ENUM('admin', 'teacher', 'student') NOT NULL,
    user_id INT NOT NULL,
    action VARCHAR(100) NOT NULL,
    description TEXT,
    ip_address VARCHAR(45),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_user (user_type, user_id),
    INDEX idx_action (action),
    INDEX idx_created (created_at)
) ENGINE=InnoDB;

-- ========================================
-- VIEWS FOR CONVENIENCE
-- ========================================

-- View: Student Complete Info
CREATE VIEW v_students_info AS
SELECT 
    s.id,
    s.student_id,
    s.full_name,
    s.email,
    s.phone,
    s.semester,
    s.cgpa,
    s.total_credits,
    s.enrollment_date,
    s.is_active,
    COUNT(DISTINCT e.id) as enrolled_courses,
    s.last_login
FROM students s
LEFT JOIN enrollments e ON s.id = e.student_id AND e.status = 'enrolled'
GROUP BY s.id;

-- View: Teacher Course Load
CREATE VIEW v_teacher_courses AS
SELECT 
    t.id,
    t.teacher_id,
    t.full_name,
    t.department,
    c.course_code,
    c.course_name,
    c.credits,
    ca.section,
    ca.academic_year,
    COUNT(DISTINCT e.student_id) as enrolled_students
FROM teachers t
JOIN course_assignments ca ON t.id = ca.teacher_id
JOIN courses c ON ca.course_id = c.id
LEFT JOIN enrollments e ON ca.id = e.assignment_id AND e.status = 'enrolled'
WHERE ca.is_active = TRUE
GROUP BY t.id, ca.id;

-- View: Student Performance
CREATE VIEW v_student_performance AS
SELECT 
    s.student_id,
    s.full_name,
    c.course_code,
    c.course_name,
    c.credits,
    g.total_marks,
    g.letter_grade,
    g.grade_point,
    e.academic_year,
    e.status
FROM students s
JOIN enrollments e ON s.id = e.student_id
JOIN courses c ON e.course_id = c.id
LEFT JOIN grades g ON e.id = g.enrollment_id;

-- ========================================
-- STORED PROCEDURES
-- ========================================

DELIMITER //

-- Calculate CGPA for a student
CREATE PROCEDURE sp_calculate_cgpa(IN p_student_id INT)
BEGIN
    DECLARE total_grade_points DECIMAL(10,2);
    DECLARE total_credits DECIMAL(10,2);
    DECLARE calculated_cgpa DECIMAL(3,2);
    
    SELECT 
        SUM(c.credits * g.grade_point),
        SUM(c.credits)
    INTO total_grade_points, total_credits
    FROM enrollments e
    JOIN courses c ON e.course_id = c.id
    JOIN grades g ON e.id = g.enrollment_id
    WHERE e.student_id = p_student_id 
    AND e.status = 'completed'
    AND g.grade_point IS NOT NULL;
    
    IF total_credits > 0 THEN
        SET calculated_cgpa = total_grade_points / total_credits;
        
        UPDATE students 
        SET cgpa = calculated_cgpa, 
            total_credits = total_credits
        WHERE id = p_student_id;
    END IF;
END//

-- Calculate attendance percentage
CREATE PROCEDURE sp_calculate_attendance(
    IN p_enrollment_id INT,
    OUT p_attendance_percentage DECIMAL(5,2)
)
BEGIN
    DECLARE total_classes INT;
    DECLARE present_count INT;
    
    SELECT COUNT(*) INTO total_classes
    FROM attendance
    WHERE enrollment_id = p_enrollment_id;
    
    SELECT COUNT(*) INTO present_count
    FROM attendance
    WHERE enrollment_id = p_enrollment_id 
    AND status IN ('present', 'late');
    
    IF total_classes > 0 THEN
        SET p_attendance_percentage = (present_count * 100.0) / total_classes;
    ELSE
        SET p_attendance_percentage = 0;
    END IF;
END//

DELIMITER ;

-- ========================================
-- TRIGGERS
-- ========================================

DELIMITER //

-- Update CGPA after grade submission
CREATE TRIGGER trg_after_grade_insert
AFTER INSERT ON grades
FOR EACH ROW
BEGIN
    DECLARE student_id_val INT;
    
    SELECT e.student_id INTO student_id_val
    FROM enrollments e
    WHERE e.id = NEW.enrollment_id;
    
    CALL sp_calculate_cgpa(student_id_val);
END//

CREATE TRIGGER trg_after_grade_update
AFTER UPDATE ON grades
FOR EACH ROW
BEGIN
    DECLARE student_id_val INT;
    
    SELECT e.student_id INTO student_id_val
    FROM enrollments e
    WHERE e.id = NEW.enrollment_id;
    
    CALL sp_calculate_cgpa(student_id_val);
END//

DELIMITER ;
