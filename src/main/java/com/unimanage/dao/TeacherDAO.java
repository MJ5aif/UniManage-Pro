package com.unimanage.dao;

import com.unimanage.model.Teacher;
import com.unimanage.util.DatabaseUtil;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class TeacherDAO {
    
    public Teacher findByReg(String reg) throws SQLException {
        String sql = "SELECT * FROM teachers WHERE reg = ?";
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, reg);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                Teacher teacher = new Teacher();
                teacher.setReg(rs.getString("reg"));
                teacher.setName(rs.getString("name"));
                teacher.setPass(rs.getString("pass"));
                return teacher;
            }
        }
        return null;
    }
    
    public List<Teacher> findAll() throws SQLException {
        List<Teacher> teachers = new ArrayList<>();
        String sql = "SELECT * FROM teachers ORDER BY reg";
        try (Connection conn = DatabaseUtil.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                Teacher teacher = new Teacher();
                teacher.setReg(rs.getString("reg"));
                teacher.setName(rs.getString("name"));
                teacher.setPass(rs.getString("pass"));
                teachers.add(teacher);
            }
        }
        return teachers;
    }
    
    public boolean insert(Teacher teacher) throws SQLException {
        String sql = "INSERT INTO teachers (reg, name, pass) VALUES (?, ?, ?)";
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, teacher.getReg());
            stmt.setString(2, teacher.getName());
            stmt.setString(3, teacher.getPass());
            return stmt.executeUpdate() > 0;
        }
    }
    
    public boolean delete(String reg) throws SQLException {
        String sql = "DELETE FROM teachers WHERE reg = ?";
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, reg);
            return stmt.executeUpdate() > 0;
        }
    }
}
