package controller;

import dao.BookingDAO;
import java.io.IOException;
import java.util.UUID;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/student/viewBookings")
public class ViewBookingServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("user_id") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        int userId = (Integer) session.getAttribute("user_id");

        if (session.getAttribute("csrfToken") == null) {
            session.setAttribute("csrfToken", UUID.randomUUID().toString());
        }

        BookingDAO dao = new BookingDAO();

        request.setAttribute("bookings", dao.getBookings(userId));
        request.getRequestDispatcher("/viewBookings.jsp").forward(request, response);
    }

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null || session.getAttribute("user_id") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        String token = (String) session.getAttribute("csrfToken");

        if (token == null || !token.equals(request.getParameter("csrfToken"))) {
            response.sendError(403);
            return;
        }

        try {
            int bookingId = Integer.parseInt(request.getParameter("bookingId"));
            int userId = (Integer) session.getAttribute("user_id");

            BookingDAO dao = new BookingDAO();
            boolean success = dao.cancelBooking(bookingId, userId);

            session.setAttribute("bookingMessage",
                    success ? "Booking cancelled successfully."
                            : "Unable to cancel booking.");

        } catch (NumberFormatException e) {
            response.sendError(400, "Invalid booking ID.");
            return;
        }

        response.sendRedirect(request.getContextPath() + "/student/viewBookings");
    }
}