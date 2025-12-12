package com.unimanage.dao;

import com.unimanage.model.Student;
import com.unimanage.util.DatabaseUtil;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class StudentDAO {
    
    public Student findByReg(String reg) throws SQLException {
        String sql = "SELECT * FROM students WHERE reg = ?";
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, reg);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                Student student = new Student();
                student.setReg(rs.getString("reg"));
                student.setName(rs.getString("name"));
                student.setPass(rs.getString("pass"));
                return student;
            }
        }
        return null;
    }
    
    public List<Student> findAll() throws SQLException {
        List<Student> students = new ArrayList<>();
        String sql = "SELECT * FROM students ORDER BY reg";
        try (Connection conn = DatabaseUtil.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            while (rs.next()) {
                Student student = new Student();
                student.setReg(rs.getString("reg"));
                student.setName(rs.getString("name"));
                student.setPass(rs.getString("pass"));
                students.add(student);
            }
        }
        return students;
    }
    
    public boolean insert(Student student) throws SQLException {
        String sql = "INSERT INTO students (reg, name, pass) VALUES (?, ?, ?)";
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, student.getReg());
            stmt.setString(2, student.getName());
            stmt.setString(3, student.getPass());
            return stmt.executeUpdate() > 0;
        }
    }
    
    public boolean delete(String reg) throws SQLException {
        String sql = "DELETE FROM students WHERE reg = ?";
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, reg);
            return stmt.executeUpdate() > 0;
        }
    }
}
