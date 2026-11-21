<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"
         import="java.util.List,java.util.Collections" %>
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
    List<?> bookings = (List<?>) request.getAttribute("bookings");
    if (bookings == null) {
        bookings = Collections.emptyList();
    }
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

        <% if (bookings.isEmpty()) { %>
            <p class="alert alert-info">You have no bookings yet.</p>
        <% } else { %>
            <div class="table-responsive">
                <table class="table table-bordered align-middle bg-white">
                    <caption class="visually-hidden">Your booking requests</caption>
                    <thead class="table-light">
                        <tr>
                            <th scope="col">Room number</th>
                            <th scope="col">Booking date</th>
                            <th scope="col">Status</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% for (Object entry : bookings) {
                               String[] booking = (String[]) entry; %>
                            <tr>
                                <td><%= escapeHtml(booking[0]) %></td>
                                <td><%= escapeHtml(booking[1]) %></td>
                                <td><%= escapeHtml(booking[2]) %></td>
                            </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        <% } %>
    </main>
</body>
</html>
