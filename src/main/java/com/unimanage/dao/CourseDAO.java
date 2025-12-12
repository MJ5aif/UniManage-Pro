package com.unimanage.dao;

import com.unimanage.model.Course;
import com.unimanage.util.DatabaseUtil;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CourseDAO {
    
    public Course findByCode(String code) throws SQLException {
        String sql = "SELECT * FROM courses WHERE code = ?";
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, code);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                Course course = new Course();
                course.setCode(rs.getString("code"));
                course.setTitle(rs.getString("title"));
                course.setCredit(rs.getFloat("credit"));
                course.setSemester(rs.getInt("semester"));
                return course;
            }
        }
        return null;
    }
    
    public List<Course> findAll() throws SQLException {
        List<Course> courses = new ArrayList<>();
        String sql = "SELECT * FROM courses ORDER BY code";
        try (Connection conn = DatabaseUtil.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                Course course = new Course();
                course.setCode(rs.getString("code"));
                course.setTitle(rs.getString("title"));
                course.setCredit(rs.getFloat("credit"));
                course.setSemester(rs.getInt("semester"));
                courses.add(course);
            }
        }
        return courses;
    }
    
    public boolean insert(Course course) throws SQLException {
        String sql = "INSERT INTO courses (code, title, credit, semester) VALUES (?, ?, ?, ?)";
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, course.getCode());
            stmt.setString(2, course.getTitle());
            stmt.setFloat(3, course.getCredit());
            stmt.setInt(4, course.getSemester());
            return stmt.executeUpdate() > 0;
        }
    }
    
    public boolean delete(String code) throws SQLException {
        String sql = "DELETE FROM courses WHERE code = ?";
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, code);
            return stmt.executeUpdate() > 0;
        }
    }
}
