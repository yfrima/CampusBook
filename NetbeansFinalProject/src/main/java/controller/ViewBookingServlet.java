
package controller;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

import util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/student/viewBookings")
public class ViewBookingServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws IOException, ServletException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("user_id") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        int userId = (Integer) session.getAttribute("user_id");

        String sql = "SELECT * FROM Bookings WHERE user_id = ?";

        List<String[]> bookings = new ArrayList<>();

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, userId);

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {
                    String roomNum = rs.getString("roomNum");
                    String bookingDate = rs.getString("bookingDate");
                    String status = rs.getString("status");

                    bookings.add(new String[]{
                        roomNum, bookingDate, status
                    });
                }
            }

            request.setAttribute("bookings", bookings);

            request.getRequestDispatcher("/viewBookings.jsp")
                    .forward(request, response);

        } catch (SQLException e) {
            throw new ServletException("Error retrieving bookings", e);
        }
    }
}
