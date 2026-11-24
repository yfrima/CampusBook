/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import util.DBConnection;
import util.PasswordUtil;

public class UserDAO {

    public boolean registerUser(String fullName,
            String email, String password) {

        String sql = "INSERT INTO Users "
                + "(full_name, email, password_hash, role) "
                + "VALUES (?, ?, ?, 'Student')";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            String hashedPassword =
                    PasswordUtil.hashPassword(password);

            ps.setString(1, fullName);
            ps.setString(2, email);
            ps.setString(3, hashedPassword);

            ps.executeUpdate();

            return true;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}