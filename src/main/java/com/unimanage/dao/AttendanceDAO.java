package com.unimanage.dao;

import com.unimanage.model.Attendance;
import com.unimanage.util.DatabaseUtil;
import java.sql.*;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class AttendanceDAO {
    
    public List<Attendance> findByStudentAndCourse(String studentReg, String courseCode) throws SQLException {
        List<Attendance> attendances = new ArrayList<>();
        String sql = "SELECT * FROM attendance WHERE student_reg = ? AND course_code = ? ORDER BY attendance_date DESC";
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, studentReg);
            stmt.setString(2, courseCode);
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                attendances.add(mapResultSet(rs));
            }
        }
        return attendances;
    }
    
    public List<Attendance> findByCourseAndDate(String courseCode, LocalDate date) throws SQLException {
        List<Attendance> attendances = new ArrayList<>();
        String sql = "SELECT a.*, s.name as student_name FROM attendance a " +
                    "JOIN students s ON a.student_reg = s.reg " +
                    "WHERE a.course_code = ? AND a.attendance_date = ? ORDER BY s.name";
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, courseCode);
            stmt.setDate(2, Date.valueOf(date));
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                attendances.add(mapResultSet(rs));
            }
        }
        return attendances;
    }
    
    public Map<String, Integer> getAttendanceStats(String studentReg, String courseCode) throws SQLException {
        Map<String, Integer> stats = new HashMap<>();
        String sql = "SELECT COUNT(*) as total, " +
                    "SUM(CASE WHEN status = 'present' THEN 1 ELSE 0 END) as present " +
                    "FROM attendance WHERE student_reg = ? AND course_code = ?";
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, studentReg);
            stmt.setString(2, courseCode);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                stats.put("total", rs.getInt("total"));
                stats.put("present", rs.getInt("present"));
            }
        }
        return stats;
    }
    
    public boolean markAttendance(String studentReg, String courseCode, LocalDate date, 
                                 String status, String markedBy) throws SQLException {
        String sql = "MERGE INTO attendance (student_reg, course_code, attendance_date, status, marked_by, marked_at) " +
                    "KEY(student_reg, course_code, attendance_date) VALUES (?, ?, ?, ?, ?, CURRENT_TIMESTAMP)";
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, studentReg);
            stmt.setString(2, courseCode);
            stmt.setDate(3, Date.valueOf(date));
            stmt.setString(4, status);
            stmt.setString(5, markedBy);
            return stmt.executeUpdate() > 0;
        }
    }
    
    private Attendance mapResultSet(ResultSet rs) throws SQLException {
        Attendance attendance = new Attendance();
        attendance.setId(rs.getInt("id"));
        attendance.setStudentReg(rs.getString("student_reg"));
        attendance.setCourseCode(rs.getString("course_code"));
        
        Date date = rs.getDate("attendance_date");
        if (date != null) {
            attendance.setAttendanceDate(date.toLocalDate());
        }
        
        attendance.setStatus(rs.getString("status"));
        attendance.setMarkedBy(rs.getString("marked_by"));
        
        Timestamp ts = rs.getTimestamp("marked_at");
        if (ts != null) {
            attendance.setMarkedAt(ts.toLocalDateTime());
        }
        
        try {
            attendance.setStudentName(rs.getString("student_name"));
        } catch (SQLException e) {}
        
        try {
            attendance.setCourseTitle(rs.getString("course_title"));
        } catch (SQLException e) {}
        
        return attendance;
    }
}
