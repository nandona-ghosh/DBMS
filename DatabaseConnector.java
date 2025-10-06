import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DatabaseConnector {
    public static void main(String[] args) {
        String url = "jdbc:oracle:thin:@localhost:1521/orclpdb.lan"; // ✅ Correct service name
        String user = "system"; // or your username
        String password = "mynewpassword"; // replace with actual password

        try (Connection conn = DriverManager.getConnection(url, user, password)) {
            System.out.println("✅ Connected to Oracle Database successfully!");
        } catch (SQLException e) {
            System.out.println("❌ Connection failed: " + e.getMessage());
            e.printStackTrace();
        }
    }
}
