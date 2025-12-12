#!/bin/bash

echo "=============================================="
echo "   Quick Setup - Using H2 Database"
echo "   (No MySQL password needed!)"
echo "=============================================="
echo ""

# Clean up old database files to ensure fresh start
echo "Cleaning up old database..."
rm -f "$HOME/unimanage_db.mv.db" "$HOME/unimanage_db.trace.db" "$HOME/unimanage_db.lock.db"

# Run the project
echo "Starting UniManage Pro..."

PROJECT_DIR="/Users/md.monowarjahansaif/Downloads/2-2/UniManage-Pro"
cd "$PROJECT_DIR"

echo "📝 Step 1: Updating pom.xml to use H2 database..."

# Backup original pom.xml
cp pom.xml pom.xml.mysql.backup

# Add H2 dependency
cat > pom_h2.xml << 'EOF'
<?xml version="1.0" encoding="UTF-8"?>
<project xmlns="http://maven.apache.org/POM/4.0.0"
         xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
         xsi:schemaLocation="http://maven.apache.org/POM/4.0.0 
         http://maven.apache.org/xsd/maven-4.0.0.xsd">
    <modelVersion>4.0.0</modelVersion>

    <groupId>com.unimanage</groupId>
    <artifactId>unimanage-pro</artifactId>
    <version>1.0.0</version>
    <packaging>war</packaging>

    <name>UniManage Pro</name>
    <description>Advanced University Management System</description>

    <properties>
        <project.build.sourceEncoding>UTF-8</project.build.sourceEncoding>
        <maven.compiler.source>17</maven.compiler.source>
        <maven.compiler.target>17</maven.compiler.target>
    </properties>

    <dependencies>
        <!-- Servlet API (Tomcat 9 compatible) -->
        <dependency>
            <groupId>javax.servlet</groupId>
            <artifactId>javax.servlet-api</artifactId>
            <version>4.0.1</version>
            <scope>provided</scope>
        </dependency>

        <!-- H2 Database (Embedded) -->
        <dependency>
            <groupId>com.h2database</groupId>
            <artifactId>h2</artifactId>
            <version>2.2.224</version>
        </dependency>

        <!-- HikariCP Connection Pool -->
        <dependency>
            <groupId>com.zaxxer</groupId>
            <artifactId>HikariCP</artifactId>
            <version>5.1.0</version>
        </dependency>

        <!-- BCrypt Password Hashing -->
        <dependency>
            <groupId>org.mindrot</groupId>
            <artifactId>jbcrypt</artifactId>
            <version>0.4</version>
        </dependency>

        <!-- JSP API (Tomcat 9 compatible) -->
        <dependency>
            <groupId>javax.servlet.jsp</groupId>
            <artifactId>javax.servlet.jsp-api</artifactId>
            <version>2.3.3</version>
            <scope>provided</scope>
        </dependency>

        <!-- JSTL (Tomcat 9 compatible) -->
        <dependency>
            <groupId>javax.servlet</groupId>
            <artifactId>jstl</artifactId>
            <version>1.2</version>
        </dependency>

        <!-- Apache Commons for Validation -->
        <dependency>
            <groupId>org.apache.commons</groupId>
            <artifactId>commons-lang3</artifactId>
            <version>3.14.0</version>
        </dependency>
        <dependency>
            <groupId>commons-validator</groupId>
            <artifactId>commons-validator</artifactId>
            <version>1.8.0</version>
        </dependency>

        <!-- Logging -->
        <dependency>
            <groupId>org.slf4j</groupId>
            <artifactId>slf4j-api</artifactId>
            <version>2.0.9</version>
        </dependency>
        <dependency>
            <groupId>ch.qos.logback</groupId>
            <artifactId>logback-classic</artifactId>
            <version>1.4.14</version>
        </dependency>
    </dependencies>

    <build>
        <finalName>unimanage-pro</finalName>
        <plugins>
            <plugin>
                <groupId>org.apache.maven.plugins</groupId>
                <artifactId>maven-compiler-plugin</artifactId>
                <version>3.11.0</version>
            </plugin>
            <plugin>
                <groupId>org.apache.maven.plugins</groupId>
                <artifactId>maven-war-plugin</artifactId>
                <version>3.4.0</version>
            </plugin>
            <!-- Jetty Maven Plugin for easy running -->
            <plugin>
                <groupId>org.eclipse.jetty</groupId>
                <artifactId>jetty-maven-plugin</artifactId>
                <version>10.0.18</version>
                <configuration>
                    <httpConnector>
                        <port>9090</port>
                    </httpConnector>
                    <webApp>
                        <contextPath>/unimanage-pro</contextPath>
                    </webApp>
                </configuration>
            </plugin>
        </plugins>
    </build>
</project>
EOF

mv pom_h2.xml pom.xml

echo "✅ pom.xml updated!"
echo ""
echo "📝 Step 2: Creating H2 database initialization script..."

mkdir -p src/main/resources

cat > src/main/resources/init_h2.sql << 'EOF'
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
EOF

echo "✅ H2 schema created!"
echo ""
echo "📝 Step 3: Updating DatabaseUtil for H2..."

cat > src/main/java/com/unimanage/util/DatabaseUtil.java << 'JAVAEOF'
package com.unimanage.util;

import com.zaxxer.hikari.HikariConfig;
import com.zaxxer.hikari.HikariDataSource;
import java.sql.Connection;
import java.sql.SQLException;
import java.sql.Statement;
import java.io.BufferedReader;
import java.io.InputStreamReader;
import org.slf4j.Logger;
import org.slf4j.LoggerFactory;

public class DatabaseUtil {
    private static final Logger logger = LoggerFactory.getLogger(DatabaseUtil.class);
    private static HikariDataSource dataSource;

    static {
        try {
            HikariConfig config = new HikariConfig();
            
            // H2 Database Configuration (Embedded - No password needed!)
            config.setJdbcUrl("jdbc:h2:~/unimanage_db;MODE=MySQL;AUTO_SERVER=TRUE");
            config.setUsername("sa");
            config.setPassword("");
            config.setDriverClassName("org.h2.Driver");
            
            // Pool Configuration
            config.setMaximumPoolSize(10);
            config.setMinimumIdle(5);
            config.setConnectionTimeout(30000);
            config.setIdleTimeout(600000);
            config.setMaxLifetime(1800000);
            
            dataSource = new HikariDataSource(config);
            
            // Initialize database with schema
            initializeDatabase();
            
            logger.info("H2 Database connection pool initialized successfully!");
        } catch (Exception e) {
            logger.error("Failed to initialize H2 database connection pool", e);
            throw new RuntimeException("Database initialization failed", e);
        }
    }
    
    private static void initializeDatabase() {
        try (Connection conn = dataSource.getConnection();
             Statement stmt = conn.createStatement();
             BufferedReader reader = new BufferedReader(
                 new InputStreamReader(
                     DatabaseUtil.class.getResourceAsStream("/init_h2.sql")))) {
            
            StringBuilder sql = new StringBuilder();
            String line;
            while ((line = reader.readLine()) != null) {
                if (!line.trim().startsWith("--") && !line.trim().isEmpty()) {
                    sql.append(line).append("\n");
                    if (line.trim().endsWith(";")) {
                        stmt.execute(sql.toString());
                        sql.setLength(0);
                    }
                }
            }
            logger.info("Database initialized with schema and sample data");
        } catch (Exception e) {
            logger.warn("Database initialization warning (may already exist): " + e.getMessage());
        }
    }

    public static Connection getConnection() throws SQLException {
        if (dataSource == null) {
            throw new SQLException("DataSource not initialized");
        }
        return dataSource.getConnection();
    }

    public static void closeDataSource() {
        if (dataSource != null && !dataSource.isClosed()) {
            dataSource.close();
            logger.info("Database connection pool closed");
        }
    }
}
JAVAEOF

echo "✅ DatabaseUtil updated for H2!"
echo ""
echo "=============================================="
echo "📦 Building the Project..."
echo "=============================================="
echo ""

mvn clean package -DskipTests

if [ $? -eq 0 ]; then
    echo ""
    echo "=============================================="
    echo "✅ BUILD SUCCESSFUL!"
    echo "=============================================="
    echo ""
    echo "🚀 Starting the application..."
    echo ""
    echo "Access at: http://localhost:9090/unimanage-pro"
    echo ""
    echo "🎓 Login Credentials:"
    echo "   Student: 2022331004 / Student@123"
    echo "   Teacher: T001 / Teacher@123"
    echo "   Admin: admin / Admin@123"
    # Run with Jetty plugin
    mvn jetty:run
else
    echo "❌ Build failed. Please check errors above."
    exit 1
fi
