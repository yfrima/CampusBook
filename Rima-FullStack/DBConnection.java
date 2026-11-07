import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;


public class DBConnection{

  public static Connection getConnection() throws SQLException{
    String url = "jdbc:mysql://localhost:3306/campusbook";
    String user = System.getenv("DBusername");

    String password = System.getenv("DBpassword");

    return DriverManager.getConnection(url, user, password);
  }
  }
