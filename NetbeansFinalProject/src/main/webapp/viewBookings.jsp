<%-- 
    Document   : viewBookings
    Created on : Nov 23, 2026, 6:21:49 PM
    Author     : Dell
--%>


<%@ page contentType="text/html" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>

<!DOCTYPE html>
<html>
<head>
    <title>CampusBook, My Bookings</title>
</head>
<body>

    <h2>My Bookings</h2>

    <%
        List<String[]> bookings =
            (List<String[]>) request.getAttribute("bookings");

        if (bookings == null || bookings.isEmpty()) {
    %>
        <p>You have no bookings yet.</p>
    <%
        } else {
    %>

    <table border="1">
        <tr>
            <th>Room Number</th>
            <th>Booking Date</th>
            <th>Status</th>
        </tr>

        <% for (String[] booking : bookings) { %>
        <tr>
            <td><%= booking[0] %></td>
            <td><%= booking[1] %></td>
            <td><%= booking[2] %></td>
        </tr>
        <% } %>
    </table>

    <% } %>

    <br>
    <a href="<%= request.getContextPath() %>/student/dashboard">
        return to Dashboard
    </a>

</body>
</html>
