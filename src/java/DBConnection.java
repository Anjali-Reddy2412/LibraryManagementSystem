import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {

    private static final String URL =
            System.getenv("LIBRARY_DB_URL");

    private static final String USER =
            System.getenv("LIBRARY_DB_USER");

    private static final String PASSWORD =
            System.getenv("LIBRARY_DB_PASSWORD");

    public static Connection getConnection() {

        try {
            if (URL == null || USER == null || PASSWORD == null) {
                throw new SQLException("Database environment variables are not configured.");
            }

            Class.forName("com.mysql.cj.jdbc.Driver");

            return DriverManager.getConnection(URL, USER, PASSWORD);

        } catch (ClassNotFoundException | SQLException e) {
            e.printStackTrace();
            return null;
        }
    }
}