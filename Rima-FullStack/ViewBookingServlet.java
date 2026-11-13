import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import jakarta.servlet.http.HttpSession;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import java.util.ArrayList;
import java.util.List;

@WebServlet("/ViewBookingServlet")
public class ViewBookingServlet extends HttpServlet{


  @Override
  protected void doGet(HttpServletRequest request, HttpServletResponse response)
    throws IOException, ServletException{


      HttpSession session = request.getSession(false);

      if(session == null || session.getAttribute("StudentID") == null)
      {
        response.sendRedirect("login.html");
        return;
    }

      String StuId = (String) session.getAttribute("StudentID");

      

        String sql = "SELECT * FROM Bookings WHERE StudentID = ?";

      List<String[]> bookings = new ArrayList<>();

        try(Connection con = DBConnection.getConnection()){

        try(PreparedStatement ps = con.prepareStatement(sql)){
        ps.setString(1, StuId);
        
        ResultSet rs= ps.executeQuery();

        
        while(rs.next()){
String roomNum= rs.getString("roomNum");
String bookingDate = rs.getString("bookingDate");
String status = rs.getString("status");

          bookings.add(new String[]{roomNum, bookingDate, status});
        }}
        
        request.setAttribute("bookings", bookings);
        request.getRequestDispatcher("viewBookings.jsp").forward(request,response);

      }catch(SQLException e){
 throw new ServletException("Error retrieving bookings", e);
      }

      
}}
