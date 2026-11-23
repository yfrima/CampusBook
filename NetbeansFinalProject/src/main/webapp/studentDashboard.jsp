<%-- 
    Document   : studentDashboard
    Created on : Nov 23, 2026, 6:24:06 PM
    Author     : Dell
--%>


<%@ page contentType="text/html" pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html>
<head>
    <title>CampusBook, Student Dashboard</title>
</head>
<body>

    <h2>Welcome to CampusBook!</h2>

    <p>
        Hello, <%= session.getAttribute("full_name") %>!
    </p>

    <h3>Student Dashboard</h3>

    <p>Manage your room reservations here.</p>

    <a href="<%= request.getContextPath() %>/booking.jsp">
        Book a Room
    </a>

    <br><br>

    <a href="<%= request.getContextPath() %>/student/viewBookings">
        View My Bookings
    </a>

    <br><br>

    <form action="<%= request.getContextPath() %>/logout"
          method="post">
        <button type="submit">Logout</button>
    </form>

</body>
</html>
