
package controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import util.DBConnection;
import util.PasswordUtil;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;
import java.sql.SQLIntegrityConstraintViolationException;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String fullName = request.getParameter("full_name");
        String email = request.getParameter("email");
        String password = request.getParameter("password");

        if (fullName == null || fullName.trim().isEmpty()
                || email == null
                || !email.trim().matches("(?i)^[A-Za-z0-9._%+-]+@ajman\\.ac\\.ae$")
                || password == null || password.length() < 6) {

            request.setAttribute("error", "Please enter valid registration details.");
            request.getRequestDispatcher("/register.jsp").forward(request, response);
            return;
        }

        String hashedPassword = PasswordUtil.hashPassword(password);

        String sql = "INSERT INTO Users (full_name, email, password_hash, role) "
                   + "VALUES (?, ?, ?, 'Student')";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, fullName.trim());
            ps.setString(2, email.trim().toLowerCase());
            ps.setString(3, hashedPassword);

            ps.executeUpdate();

            response.sendRedirect(request.getContextPath() + "/login.jsp?registered=true");

        } catch (SQLIntegrityConstraintViolationException e) {

            request.setAttribute("error", "This email is already registered.");
            request.getRequestDispatcher("/register.jsp").forward(request, response);

        } catch (SQLException e) {
            throw new ServletException("Registration database error", e);
        }
    }
}
