import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Date;
import java.sql.Time;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/AdminBookingServlet")
public class AdminBookingServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || !"ADMIN".equalsIgnoreCase(String.valueOf(session.getAttribute("role")))) {
            response.sendRedirect("login.jsp");
            return;
        }

        String action = request.getParameter("action"); // "approve" or "reject"
        String bookingIdStr = request.getParameter("bookingId");

        if (action == null || bookingIdStr == null || bookingIdStr.isEmpty()) {
            response.sendRedirect("adminDashboard.jsp");
            return;
        }

        int bookingId = Integer.parseInt(bookingIdStr);
        Connection conn = null;

        try {
            conn = DBConnection.getConnection();
            conn.setAutoCommit(false); // Prevent race conditions during approval

            // 1. Fetch booking details and lock row
            String fetchSql = "SELECT facility_id, booking_date, start_time, end_time, status " +
                              "FROM Bookings WHERE booking_id = ? FOR UPDATE";
            int facilityId = 0;
            Date bookingDate = null;
            Time startTime = null;
            Time endTime = null;
            String currentStatus = null;

            try (PreparedStatement psFetch = conn.prepareStatement(fetchSql)) {
                psFetch.setInt(1, bookingId);
                try (ResultSet rs = psFetch.executeQuery()) {
                    if (rs.next()) {
                        facilityId = rs.getInt("facility_id");
                        bookingDate = rs.getDate("booking_date");
                        startTime = rs.getTime("start_time");
                        endTime = rs.getTime("end_time");
                        currentStatus = rs.getString("status");
                    } else {
                        conn.rollback();
                        session.setAttribute("error", "Booking #" + bookingId + " not found.");
                        response.sendRedirect("adminDashboard.jsp");
                        return;
                    }
                }
            }

            if (!"Pending".equalsIgnoreCase(currentStatus)) {
                conn.rollback();
                session.setAttribute("error", "Booking #" + bookingId + " has already been processed.");
                response.sendRedirect("adminDashboard.jsp");
                return;
            }

            if ("approve".equalsIgnoreCase(action)) {
                // 2. Scheduling Conflict Detection: new_start < existing_end AND new_end > existing_start
                String conflictSql = "SELECT COUNT(*) FROM Bookings " +
                                     "WHERE facility_id = ? " +
                                     "AND booking_date = ? " +
                                     "AND status = 'Approved' " +
                                     "AND (? < end_time AND ? > start_time)";

                boolean hasConflict = false;
                try (PreparedStatement psConflict = conn.prepareStatement(conflictSql)) {
                    psConflict.setInt(1, facilityId);
                    psConflict.setDate(2, bookingDate);
                    psConflict.setTime(3, startTime);
                    psConflict.setTime(4, endTime);
                    try (ResultSet rsConflict = psConflict.executeQuery()) {
                        if (rsConflict.next()) {
                            hasConflict = rsConflict.getInt(1) > 0;
                        }
                    }
                }

                if (hasConflict) {
                    conn.rollback();
                    session.setAttribute("error",
                            "Conflict detected! Another approved booking already exists for this room and time slot.");
                } else {
                    updateStatus(conn, bookingId, "Approved");
                    conn.commit();
                    session.setAttribute("message", "Booking #" + bookingId + " approved successfully.");
                }

            } else if ("reject".equalsIgnoreCase(action)) {
                updateStatus(conn, bookingId, "Rejected");
                conn.commit();
                session.setAttribute("message", "Booking #" + bookingId + " rejected.");
            } else {
                conn.rollback();
            }

            response.sendRedirect("adminDashboard.jsp");

        } catch (SQLException e) {
            if (conn != null) {
                try { conn.rollback(); } catch (SQLException ignored) {}
            }
            throw new ServletException("Error processing booking approval/rejection", e);
        } finally {
            if (conn != null) {
                try {
                    conn.setAutoCommit(true);
                    conn.close();
                } catch (SQLException ignored) {}
            }
        }
    }

    private void updateStatus(Connection conn, int bookingId, String status) throws SQLException {
        String updateSql = "UPDATE Bookings SET status = ? WHERE booking_id = ?";
        try (PreparedStatement psUpdate = conn.prepareStatement(updateSql)) {
            psUpdate.setString(1, status);
            psUpdate.setInt(2, bookingId);
            psUpdate.executeUpdate();
        }
    }
}
