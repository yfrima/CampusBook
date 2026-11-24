/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */

/**
 *
 * @author Dell
 */

package util;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {

    public static Connection getConnection() throws SQLException {

        String url = "jdbc:mysql://localhost:3306/campusbook?sslMode=DISABLED&allowPublicKeyRetrieval=true";
        String user = System.getenv("DBusername");
        String password = System.getenv("DB_PASSWORD");

        
try {
    Class.forName("com.mysql.cj.jdbc.Driver");
} catch (ClassNotFoundException e) {
    throw new SQLException("MySQL JDBC driver not found", e);
}

return DriverManager.getConnection(url, user, password);

    }
}

