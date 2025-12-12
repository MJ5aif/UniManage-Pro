package com.unimanage.dao;

import com.unimanage.model.Admin;
import com.unimanage.util.DatabaseUtil;
import java.sql.*;

public class AdminDAO {
    
    public Admin findByReg(String reg) throws SQLException {
        String sql = "SELECT * FROM admins WHERE reg = ?";
        try (Connection conn = DatabaseUtil.getConnection();
             PreparedStatement stmt = conn.prepareStatement(sql)) {
            stmt.setString(1, reg);
            ResultSet rs = stmt.executeQuery();
            if (rs.next()) {
                Admin admin = new Admin();
                admin.setReg(rs.getString("reg"));
                admin.setPass(rs.getString("pass"));
                return admin;
            }
        }
        return null;
    }
}
