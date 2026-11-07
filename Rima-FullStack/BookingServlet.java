import java.io.IOException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

@WebServlet("/BookingServlet")
  public class BookingServlet extends HttpServlet{


    @Override
  protected void doPost ( HttpServletRequest request, HttpServletResponse response)
   throws ServletException, IOException {

     String StuName = request.getParameter("StudentNAME");
     String StuId = request.getParameter("StudentID");
     String major = request.getParameter("major");
     String roomNum = request.getParameter("roomNUM");
     String bookingDate = request.getParameter("bookingDATE");

     String session = request.getParameter("session");

     if( StuName == null|| StuId == null || major == null || roomNum == null || bookingDate == null || session == null)
     {

      response.sendError(400, "please fill all required fields!");
       return;
     }
     
}

  }




