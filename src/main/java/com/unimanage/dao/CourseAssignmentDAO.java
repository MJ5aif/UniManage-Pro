package com.unimanage.dao;

import com.unimanage.model.CourseAssignment;
import com.unimanage.util.DatabaseUtil;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CourseAssignmentDAO {
    
    public List<CourseAssignment> findByTeacherReg(String teacherReg) throws SQLException {
        List<CourseAssignment> assignments = new ArrayList<>();
        String sql = "SELECT ca.*, c.title, c.credit FROM course_assignments ca " +
                    "JOIN courses c ON ca.course_code = c.code " +
                    "WHERE ca.teacher_reg = ? ORDER BY c.code";
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, teacherReg);
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                CourseAssignment assignment = new CourseAssignment();
                assignment.setId(rs.getInt("id"));
                assignment.setCourseCode(rs.getString("course_code"));
                assignment.setTeacherReg(rs.getString("teacher_reg"));
                assignment.setCourseTitle(rs.getString("title"));
                assignment.setCourseCredit(rs.getFloat("credit"));
                assignments.add(assignment);
            }
        }
        return assignments;
    }
    
    public List<CourseAssignment> findByCourseCode(String courseCode) throws SQLException {
        List<CourseAssignment> assignments = new ArrayList<>();
        String sql = "SELECT ca.*, t.name as teacher_name FROM course_assignments ca " +
                    "JOIN teachers t ON ca.teacher_reg = t.reg " +
                    "WHERE ca.course_code = ?";
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, courseCode);
            ResultSet rs = stmt.executeQuery();
            while (rs.next()) {
                CourseAssignment assignment = new CourseAssignment();
                assignment.setId(rs.getInt("id"));
                assignment.setCourseCode(rs.getString("course_code"));
                assignment.setTeacherReg(rs.getString("teacher_reg"));
                assignment.setTeacherName(rs.getString("teacher_name"));
                assignments.add(assignment);
            }
        }
        return assignments;
    }
    
    public boolean insert(String courseCode, String teacherReg) throws SQLException {
        String sql = "INSERT INTO course_assignments (course_code, teacher_reg) VALUES (?, ?)";
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, courseCode);
            stmt.setString(2, teacherReg);
            return stmt.executeUpdate() > 0;
        }
    }
    
    public boolean delete(int id) throws SQLException {
        String sql = "DELETE FROM course_assignments WHERE id = ?";
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setInt(1, id);
            return stmt.executeUpdate() > 0;
        }
    }
    
    public boolean delete(String courseCode, String teacherReg) throws SQLException {
        String sql = "DELETE FROM course_assignments WHERE course_code = ? AND teacher_reg = ?";
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, courseCode);
            stmt.setString(2, teacherReg);
            return stmt.executeUpdate() > 0;
        }
    }
    
    public List<CourseAssignment> findAll() throws SQLException {
        List<CourseAssignment> assignments = new ArrayList<>();
        String sql = "SELECT ca.*, c.title, c.credit, t.name as teacher_name " +
                    "FROM course_assignments ca " +
                    "JOIN courses c ON ca.course_code = c.code " +
                    "JOIN teachers t ON ca.teacher_reg = t.reg " +
                    "ORDER BY c.code";
        try (Connection conn = DatabaseUtil.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                CourseAssignment assignment = new CourseAssignment();
                assignment.setId(rs.getInt("id"));
                assignment.setCourseCode(rs.getString("course_code"));
                assignment.setTeacherReg(rs.getString("teacher_reg"));
                assignment.setCourseTitle(rs.getString("title"));
                assignment.setCourseCredit(rs.getFloat("credit"));
                assignment.setTeacherName(rs.getString("teacher_name"));
                assignments.add(assignment);
            }
        }
        return assignments;
    }
}
