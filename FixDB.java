
import java.sql.*;

public class FixDB {
    public static void main(String[] args) {
        String url = "jdbc:h2:~/unimanage_db;MODE=MySQL;AUTO_SERVER=TRUE";
        String user = "sa";
        String password = "";
        
        try {
            Class.forName("org.h2.Driver");
            Connection conn = DriverManager.getConnection(url, user, password);
            Statement stmt = conn.createStatement();
            
            String[] inserts = {
                "INSERT INTO students (reg, name, pass) VALUES ('2022331043', 'MD Monowar Jahan Saif', '1234')",
                "INSERT INTO students (reg, name, pass) VALUES ('2022331007', 'Abdullah Al Saim', '1234')"
            };
            
            for (String sql : inserts) {
                try {
                    stmt.executeUpdate(sql);
                    System.out.println("Inserted: " + sql);
                } catch (SQLException e) {
                    System.out.println("Failed: " + sql + " -> " + e.getMessage());
                }
            }
            
            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
