
<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="dao.BookingDAO" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.UUID" %>

<%!
    private String escapeHtml(String value) {
        if (value == null) return "";
        return value.replace("&", "&amp;")
                    .replace("<", "&lt;")
                    .replace(">", "&gt;")
                    .replace("\"", "&quot;")
                    .replace("'", "&#39;");
    }
%>

<%
    if (session.getAttribute("user_id") == null
            || !"Admin".equalsIgnoreCase(
                    (String) session.getAttribute("role"))) {
        response.sendError(403);
        return;
    }

    BookingDAO bookingDAO = new BookingDAO();

    String csrfToken = (String) session.getAttribute("csrfToken");

    if (csrfToken == null) {
        csrfToken = UUID.randomUUID().toString();
        session.setAttribute("csrfToken", csrfToken);
    }

    if ("POST".equalsIgnoreCase(request.getMethod())) {

        if (!csrfToken.equals(request.getParameter("csrfToken"))) {
            response.sendError(403);
            return;
        }

        try {
            int bookingId = Integer.parseInt(
                    request.getParameter("bookingId"));

            String status = request.getParameter("status");

            boolean success = bookingDAO.updateBookingStatus(
                    bookingId, status);

            session.setAttribute("requestMessage",
        success ? "Booking status updated successfully."
                : "Unable to update booking. There may be a scheduling conflict or the booking is no longer pending.");

        } catch (NumberFormatException e) {
            response.sendError(400, "Invalid booking ID.");
            return;
        }

        response.sendRedirect(request.getContextPath()
                + "/adminDashboard.jsp");
        return;
    }

    List<String[]> bookings = bookingDAO.getAllBookings();

    String message = (String) session.getAttribute("requestMessage");
    session.removeAttribute("requestMessage");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Admin Dashboard | CampusBook</title>
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
</head>

<body class="bg-light">

    <header class="bg-white border-bottom">
        <div class="container py-3 d-flex justify-content-between align-items-center">
            <span class="fw-bold text-primary">CampusBook</span>

            <form method="post"
                  action="${pageContext.request.contextPath}/logout">
                <button type="submit"
                        class="btn btn-outline-secondary btn-sm">
                    Log out
                </button>
            </form>
        </div>
    </header>

    <main class="container py-4">

        <h1 class="h2">Admin Dashboard</h1>

        <a href="${pageContext.request.contextPath}/manageFacilities.jsp"
           class="btn btn-outline-primary mt-2 mb-4">
            Manage facilities
        </a>

        <h2 class="h5">Booking Requests</h2>

        <% if (message != null) { %>
            <p class="alert alert-info" role="status">
                <%= escapeHtml(message) %>
            </p>
        <% } %>

        <div class="table-responsive">

            <table class="table table-bordered align-middle bg-white">

                <caption class="visually-hidden">
                    Student booking requests
                </caption>

                <thead class="table-light">
                    <tr>
                        <th scope="col">Student</th>
                        <th scope="col">Facility</th>
                        <th scope="col">Date</th>
                        <th scope="col">Booking Time</th>
                        <th scope="col">Status</th>
                        <th scope="col">Action</th>
                    </tr>
                </thead>

                <tbody>

                    <% if (bookings.isEmpty()) { %>

                    <tr>
                        <td colspan="6" class="text-center">
                            No booking requests found.
                        </td>
                    </tr>

                    <% } else {
                        for (String[] booking : bookings) {

                            String status = booking[5];

                            String badgeClass = "text-bg-warning";

                            if ("Approved".equals(status)) {
                                badgeClass = "text-bg-success";
                            } else if ("Rejected".equals(status)) {
                                badgeClass = "text-bg-danger";
                            }
                    %>

                    <tr>

                        <th scope="row">
                            <%= escapeHtml(booking[1]) %>
                        </th>

                        <td><%= escapeHtml(booking[2]) %></td>

                        <td><%= escapeHtml(booking[3]) %></td>

                        <td><%= escapeHtml(booking[4]) %></td>

                        <td>
                            <span class="badge <%= badgeClass %>">
                                <%= escapeHtml(status) %>
                            </span>
                        </td>

                        <td>

                            <% if ("Pending".equals(status)) { %>

                            <form method="post"
                                  action="${pageContext.request.contextPath}/adminDashboard.jsp"
                                  class="d-flex flex-wrap gap-2">

                                <input type="hidden"
                                       name="bookingId"
                                       value="<%= escapeHtml(booking[0]) %>">

                                <input type="hidden"
                                       name="csrfToken"
                                       value="<%= escapeHtml(csrfToken) %>">

                                <button type="submit"
                                        name="status"
                                        value="Approved"
                                        class="btn btn-success btn-sm">
                                    Approve
                                </button>

                                <button type="submit"
                                        name="status"
                                        value="Rejected"
                                        class="btn btn-outline-danger btn-sm">
                                    Reject
                                </button>

                            </form>

                            <% } else { %>

                                <span class="text-secondary">
                                    Completed
                                </span>

                            <% } %>

                        </td>

                    </tr>

                    <% }
                    } %>

                </tbody>
            </table>
        </div>
    </main>
</body>
</html>
