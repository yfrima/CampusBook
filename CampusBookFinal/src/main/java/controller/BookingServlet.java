package controller;

import java.io.IOException;
import dao.BookingDAO;
import java.time.LocalTime;
import java.time.format.DateTimeParseException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/student/booking")
public class BookingServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession userSession = request.getSession(false);

        if (userSession == null
                || userSession.getAttribute("user_id") == null) {
            response.sendRedirect(request.getContextPath() + "/login.jsp");
            return;
        }

        String StuName = request.getParameter("StudentNAME");
        String StuId = request.getParameter("StudentID");
        String major = request.getParameter("major");
        String roomNum = request.getParameter("roomNUM");
        String bookingDate = request.getParameter("bookingDATE");
        String startTime = request.getParameter("startTime");
        String endTime = request.getParameter("endTime");
        String facilityId = request.getParameter("facilityId");

        if (StuName == null || StuName.trim().isEmpty()
                || StuId == null || StuId.trim().isEmpty()
                || major == null || major.trim().isEmpty()
                || roomNum == null || roomNum.trim().isEmpty()
                || bookingDate == null || bookingDate.trim().isEmpty()
                || startTime == null || startTime.trim().isEmpty()
                || endTime == null || endTime.trim().isEmpty()
                || facilityId == null || facilityId.trim().isEmpty()) {

            response.sendError(400, "Please fill all required fields!");
            return;
        }

        int userId = (Integer) userSession.getAttribute("user_id");

        try {
            int facility = Integer.parseInt(facilityId);
            LocalTime start = LocalTime.parse(startTime);
            LocalTime end = LocalTime.parse(endTime);

            if (!end.isAfter(start)) {
                response.sendError(400, "End time must be after start time.");
                return;
            }

            BookingDAO bookingDAO = new BookingDAO();

            boolean success = bookingDAO.addBooking(
                    userId, facility, StuId, major,
                    roomNum, bookingDate, startTime, endTime);

            if (success) {
                userSession.setAttribute("bookingMessage",
                        "Booking submitted successfully! "
                        + "Simulated email confirmation: Dear " + StuName
                        + ", your booking request for " + bookingDate
                        + " from " + startTime + " to " + endTime
                        + " has been received and is pending approval.");

                response.sendRedirect(request.getContextPath()
                        + "/student/viewBookings");
            } else {
                response.sendError(400,
                        "Booking could not be saved. The facility may be unavailable.");
            }

        } catch (DateTimeParseException e) {
            response.sendError(400, "Invalid booking time.");
        } catch (IllegalArgumentException e) {
            response.sendError(400, "Invalid facility ID or booking date.");
        }
    }
}