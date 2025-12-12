
import java.sql.*;

public class CheckDB {
    public static void main(String[] args) {
        String url = "jdbc:h2:~/unimanage_db;MODE=MySQL;AUTO_SERVER=TRUE";
        String user = "sa";
        String password = "";
        
        try {
            Class.forName("org.h2.Driver");
            Connection conn = DriverManager.getConnection(url, user, password);
            Statement stmt = conn.createStatement();
            
            try {
                ResultSet rsPath = stmt.executeQuery("SELECT DATABASE_PATH()");
                if (rsPath.next()) {
                    System.out.println("Database Path: " + rsPath.getString(1));
                }
            } catch (Exception e) {
                System.out.println("Could not get DB path: " + e.getMessage());
            }
            
            System.out.println("--- Students ---");
            ResultSet rs = stmt.executeQuery("SELECT * FROM students");
            while (rs.next()) {
                System.out.println(rs.getString("reg") + " | " + rs.getString("name") + " | " + rs.getString("pass"));
            }
            
            conn.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}
