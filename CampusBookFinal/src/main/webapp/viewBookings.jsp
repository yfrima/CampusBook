<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"
         import="java.util.List" %>
<%!
    private String escapeHtml(String value) {
        if (value == null) {
            return "";
        }
        return value.replace("&", "&amp;")
                    .replace("<", "&lt;")
                    .replace(">", "&gt;")
                    .replace("\"", "&quot;")
                    .replace("'", "&#39;");
    }
%>
<%
    List<String[]> bookings = (List<String[]>) request.getAttribute("bookings");

    String message = (String) session.getAttribute("bookingMessage");
    session.removeAttribute("bookingMessage");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>My Bookings | CampusBook</title>
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
</head>
<body class="bg-light">
    <main class="container py-4">
        <a href="<%= request.getContextPath() %>/student/dashboard">Back to dashboard</a>
        <h1 class="h2 mt-3 mb-4">My Bookings</h1>

        <% if (message != null) { %>
            <div class="alert alert-info">
                <%= escapeHtml(message) %>
            </div>
        <% } %>

        <% if (bookings == null || bookings.isEmpty()) { %>
            <p class="alert alert-info">You have no bookings yet.</p>
        <% } else { %>
            <div class="table-responsive">
                <table class="table table-bordered align-middle bg-white">
                    <thead class="table-light">
                        <tr>
                            <th>Room number</th>
                            <th>Booking date</th>
                            <th>Start time</th>
                            <th>End time</th>
                            <th>Status</th>
                            <th>Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (String[] booking : bookings) { %>
                            <tr>
                                <td><%= escapeHtml(booking[0]) %></td>
                                <td><%= escapeHtml(booking[1]) %></td>
                                <td><%= escapeHtml(booking[2]) %></td>
                                <td><%= escapeHtml(booking[3]) %></td>
                                <td><%= escapeHtml(booking[4]) %></td>
                                <td>
                                    <% if (booking[4].equals("Pending")
                                            || booking[4].equals("Approved")) { %>

                                        <form method="post"
                                              action="<%= request.getContextPath() %>/student/viewBookings"
                                              onsubmit="return confirm('Cancel this booking?');">

                                            <input type="hidden" name="bookingId"
                                                   value="<%= escapeHtml(booking[5]) %>">

                                            <input type="hidden" name="csrfToken"
                                                   value="<%= escapeHtml((String) session.getAttribute("csrfToken")) %>">

                                            <button class="btn btn-outline-danger btn-sm">
                                                Cancel
                                            </button>
                                        </form>

                                    <% } else { %>
                                        Completed
                                    <% } %>
                                </td>
                            </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        <% } %>
    </main>
</body>
</html>