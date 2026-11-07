import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import jakarta.servlet.http.HttpSession;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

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

      try {

        String sql = "SELECT * FROM Bookings WHERE StudentID = ?";

        Connection con = DBConnection.getConnection();

        PreparedStatement ps = con.prepareStatement(sql);
        ps.setString(1, StuId);
        

        

      }catch(SQLException e){

      }

      
}
