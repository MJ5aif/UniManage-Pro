import java.sql.*;
import java.time.LocalDate;

public class PopulateData {
    public static void main(String[] args) {
        try {
            Class.forName("org.h2.Driver");
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
            return;
        }
        String url = "jdbc:h2:~/unimanage_db;MODE=MySQL;AUTO_SERVER=TRUE";
        String user = "sa";
        String password = "";

        try (Connection conn = DriverManager.getConnection(url, user, password)) {
            System.out.println("Connected to database.");
            
            String studentReg = "2022331043"; // MD Monowar Jahan Saif

            // 1. Clear existing data for this student to avoid duplicates
            clearData(conn, studentReg);

            // 2. Insert Course Registrations
            insertRegistration(conn, studentReg, "CSE101", "1");
            insertRegistration(conn, studentReg, "CSE102", "1");
            insertRegistration(conn, studentReg, "CSE103", "1");
            insertRegistration(conn, studentReg, "CSE201", "2"); // Currently active course

            // 3. Insert Grades (for completed courses)
            insertGrade(conn, studentReg, "CSE101", "A+", 95.0);
            insertGrade(conn, studentReg, "CSE102", "A", 88.0);
            insertGrade(conn, studentReg, "CSE103", "A-", 82.0);

            // 4. Insert Attendance (for active course CSE201)
            // 5 classes held, 4 present, 1 absent
            insertAttendance(conn, studentReg, "CSE201", "2023-11-01", "present");
            insertAttendance(conn, studentReg, "CSE201", "2023-11-03", "present");
            insertAttendance(conn, studentReg, "CSE201", "2023-11-05", "absent");
            insertAttendance(conn, studentReg, "CSE201", "2023-11-08", "present");
            insertAttendance(conn, studentReg, "CSE201", "2023-11-10", "present");

            System.out.println("Data population complete for user: " + studentReg);

        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    private static void clearData(Connection conn, String reg) throws SQLException {
        try (Statement stmt = conn.createStatement()) {
            stmt.executeUpdate("DELETE FROM grades WHERE student_reg = '" + reg + "'");
            stmt.executeUpdate("DELETE FROM attendance WHERE student_reg = '" + reg + "'");
            stmt.executeUpdate("DELETE FROM course_registration WHERE student_reg = '" + reg + "'");
            System.out.println("Cleared existing data.");
        }
    }

    private static void insertRegistration(Connection conn, String reg, String code, String sem) throws SQLException {
        String sql = "INSERT INTO course_registration (student_reg, course_code, semester) VALUES (?, ?, ?)";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, reg);
            stmt.setString(2, code);
            stmt.setString(3, sem);
            stmt.executeUpdate();
            System.out.println("Registered for " + code);
        }
    }

    private static void insertGrade(Connection conn, String reg, String code, String grade, double marks) throws SQLException {
        String sql = "INSERT INTO grades (student_reg, course_code, grade, marks, submitted_by) VALUES (?, ?, ?, ?, 'T001')";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, reg);
            stmt.setString(2, code);
            stmt.setString(3, grade);
            stmt.setDouble(4, marks);
            stmt.executeUpdate();
            System.out.println("Added grade for " + code);
        }
    }

    private static void insertAttendance(Connection conn, String reg, String code, String date, String status) throws SQLException {
        String sql = "INSERT INTO attendance (student_reg, course_code, attendance_date, status, marked_by) VALUES (?, ?, ?, ?, 'T001')";
        try (PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, reg);
            stmt.setString(2, code);
            stmt.setDate(3, Date.valueOf(date));
            stmt.setString(4, status);
            stmt.executeUpdate();
            System.out.println("Marked attendance for " + date);
        }
    }
}
