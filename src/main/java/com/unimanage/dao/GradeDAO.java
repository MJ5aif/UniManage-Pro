package com.unimanage.dao;

import com.unimanage.model.Grade;
import com.unimanage.util.DatabaseUtil;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class GradeDAO {
    
    public List<Grade> findByStudentReg(String studentReg) throws SQLException {
        List<Grade> grades = new ArrayList<>();
        String sql = "SELECT g.*, c.title as course_title FROM grades g " +
                    "JOIN courses c ON g.course_code = c.code " +
                    "WHERE g.student_reg = ? ORDER BY g.submitted_at DESC";
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, studentReg);
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                grades.add(mapResultSet(rs));
            }
        }
        return grades;
    }
    
    public List<Grade> findByCourseCode(String courseCode) throws SQLException {
        List<Grade> grades = new ArrayList<>();
        String sql = "SELECT g.*, s.name as student_name FROM grades g " +
                    "JOIN students s ON g.student_reg = s.reg " +
                    "WHERE g.course_code = ? ORDER BY s.name";
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, courseCode);
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                grades.add(mapResultSet(rs));
            }
        }
        return grades;
    }
    
    public Grade findByStudentAndCourse(String studentReg, String courseCode) throws SQLException {
        String sql = "SELECT g.*, c.title as course_title, s.name as student_name FROM grades g " +
                    "JOIN courses c ON g.course_code = c.code " +
                    "JOIN students s ON g.student_reg = s.reg " +
                    "WHERE g.student_reg = ? AND g.course_code = ?";
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, studentReg);
            stmt.setString(2, courseCode);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                return mapResultSet(rs);
            }
        }
        return null;
    }
    
    public boolean insertOrUpdate(String studentReg, String courseCode, String grade, 
                                  double marks, String submittedBy) throws SQLException {
        String sql = "MERGE INTO grades (student_reg, course_code, grade, marks, submitted_by, submitted_at) " +
                    "KEY(student_reg, course_code) VALUES (?, ?, ?, ?, ?, CURRENT_TIMESTAMP)";
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, studentReg);
            stmt.setString(2, courseCode);
            stmt.setString(3, grade);
            stmt.setDouble(4, marks);
            stmt.setString(5, submittedBy);
            return stmt.executeUpdate() > 0;
        }
    }
    
    private Grade mapResultSet(ResultSet rs) throws SQLException {
        Grade grade = new Grade();
        grade.setId(rs.getInt("id"));
        grade.setStudentReg(rs.getString("student_reg"));
        grade.setCourseCode(rs.getString("course_code"));
        grade.setGrade(rs.getString("grade"));
        grade.setMarks(rs.getBigDecimal("marks"));
        grade.setSubmittedBy(rs.getString("submitted_by"));
        
        Timestamp ts = rs.getTimestamp("submitted_at");
        if (ts != null) {
            grade.setSubmittedAt(ts.toLocalDateTime());
        }
        
        try {
            grade.setCourseTitle(rs.getString("course_title"));
        } catch (SQLException e) {}
        
        try {
            grade.setStudentName(rs.getString("student_name"));
        } catch (SQLException e) {}
        
        return grade;
    }
}
