
package controller;

import java.io.IOException;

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
        String session = request.getParameter("session");

        if (StuName == null || StuName.trim().isEmpty()
                || StuId == null || StuId.trim().isEmpty()
                || major == null || major.trim().isEmpty()
                || roomNum == null || roomNum.trim().isEmpty()
                || bookingDate == null || bookingDate.trim().isEmpty()
                || session == null || session.trim().isEmpty()) {

            response.sendError(400, "please fill all required fields!");
            return;
        }


        response.sendError(501, "Booking storage is not implemented yet.");
    }
}
