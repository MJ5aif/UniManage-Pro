package com.unimanage.dao;

import com.unimanage.model.CourseRegistration;
import com.unimanage.util.DatabaseUtil;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CourseRegistrationDAO {
    
    public List<CourseRegistration> findByStudentReg(String studentReg) throws SQLException {
        List<CourseRegistration> registrations = new ArrayList<>();
        String sql = "SELECT cr.*, c.title, c.credit FROM course_registration cr " +
                    "JOIN courses c ON cr.course_code = c.code " +
                    "WHERE cr.student_reg = ? ORDER BY cr.semester, c.code";
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, studentReg);
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                CourseRegistration reg = new CourseRegistration();
                reg.setId(rs.getInt("id"));
                reg.setStudentReg(rs.getString("student_reg"));
                reg.setCourseCode(rs.getString("course_code"));
                reg.setSemester(rs.getString("semester"));
                reg.setCourseTitle(rs.getString("title"));
                reg.setCourseCredit(rs.getFloat("credit"));
                registrations.add(reg);
            }
        }
        return registrations;
    }
    
    public List<CourseRegistration> findByCourseCode(String courseCode) throws SQLException {
        List<CourseRegistration> registrations = new ArrayList<>();
        String sql = "SELECT * FROM course_registration WHERE course_code = ?";
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, courseCode);
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                CourseRegistration reg = new CourseRegistration();
                reg.setId(rs.getInt("id"));
                reg.setStudentReg(rs.getString("student_reg"));
                reg.setCourseCode(rs.getString("course_code"));
                reg.setSemester(rs.getString("semester"));
                registrations.add(reg);
            }
        }
        return registrations;
    }
    
    public int countByStudentReg(String studentReg) throws SQLException {
        String sql = "SELECT COUNT(*) FROM course_registration WHERE student_reg = ?";
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, studentReg);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                return rs.getInt(1);
            }
        }
        return 0;
    }

    public int countByCourseCode(String courseCode) throws SQLException {
        String sql = "SELECT COUNT(*) FROM course_registration WHERE course_code = ?";
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, courseCode);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                return rs.getInt(1);
            }
        }
        return 0;
    }
}
