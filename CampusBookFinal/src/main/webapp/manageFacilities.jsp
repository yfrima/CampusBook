<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="dao.FacilityDAO, java.util.List, java.util.UUID" %>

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
    if (session.getAttribute("user_id") == null ||
        !"Admin".equalsIgnoreCase((String) session.getAttribute("role"))) {
        response.sendError(403);
        return;
    }

    FacilityDAO dao = new FacilityDAO();
    String token = (String) session.getAttribute("csrfToken");

    if (token == null) {
        token = UUID.randomUUID().toString();
        session.setAttribute("csrfToken", token);
    }

    if (request.getMethod().equals("POST")) {
        request.setCharacterEncoding("UTF-8");

        if (!token.equals(request.getParameter("csrfToken"))) {
            response.sendError(403);
            return;
        }

        String id = request.getParameter("facilityId");
        String name = request.getParameter("facilityName");
        String type = request.getParameter("type");
        String location = request.getParameter("location");
        String status = request.getParameter("availabilityStatus");

        try {
            int capacity = Integer.parseInt(request.getParameter("capacity"));

            if (name == null || name.trim().isEmpty() || name.length() > 100 ||
                location == null || location.trim().isEmpty() || location.length() > 100 ||
                capacity < 1 ||
                (!"Study room".equals(type) && !"Computer lab".equals(type)) ||
                (!"Available".equals(status) && !"Unavailable".equals(status))) {
                response.sendError(400, "Invalid facility details.");
                return;
            }

            boolean saved;

            if (id == null || id.isEmpty()) {
                saved = dao.addFacility(name.trim(), type, location.trim(), capacity, status);
            } else {
                saved = dao.updateFacility(Integer.parseInt(id),
                        name.trim(), type, location.trim(), capacity, status);
            }

            if (saved) {
                session.setAttribute("facilityMessage", "Facility saved successfully.");
            } else {
                session.setAttribute("facilityMessage", "Unable to save facility.");
            }

        } catch (NumberFormatException e) {
            response.sendError(400, "Invalid facility ID or capacity.");
            return;
        }

        response.sendRedirect(request.getContextPath() + "/manageFacilities.jsp");
        return;
    }

    List<String[]> facilities = dao.getAllFacilities();
    String message = (String) session.getAttribute("facilityMessage");
    session.removeAttribute("facilityMessage");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Manage Facilities | CampusBook</title>
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
</head>
<body class="bg-light">
    <main class="container py-4">
        <a href="${pageContext.request.contextPath}/adminDashboard.jsp">Back to admin dashboard</a>
        <h1 class="h2 mt-3">Manage Facilities</h1>

        <form id="facilityForm" method="post"
              action="${pageContext.request.contextPath}/manageFacilities.jsp"
              class="card border-0 shadow-sm p-4 mb-4">

            <input type="hidden" id="facilityId" name="facilityId">
            <input type="hidden" name="csrfToken" value="<%= token %>">

            <h2 id="formTitle" class="h5 mb-3">Add a facility</h2>

            <div class="row g-3">
                <div class="col-md-6">
                    <label for="facilityName" class="form-label">Facility name</label>
                    <input id="facilityName" name="facilityName"
                           class="form-control" maxlength="100" required>
                </div>

                <div class="col-md-6">
                    <label for="facilityType" class="form-label">Type</label>
                    <select id="facilityType" name="type" class="form-select">
                        <option>Study room</option>
                        <option>Computer lab</option>
                    </select>
                </div>

                <div class="col-md-6">
                    <label for="facilityLocation" class="form-label">Location</label>
                    <input id="facilityLocation" name="location"
                           class="form-control" maxlength="100" required>
                </div>

                <div class="col-md-3">
                    <label for="facilityCapacity" class="form-label">Capacity</label>
                    <input type="number" id="facilityCapacity" name="capacity"
                           class="form-control" min="1" required>
                </div>

                <div class="col-md-3">
                    <label for="facilityStatus" class="form-label">Status</label>
                    <select id="facilityStatus" name="availabilityStatus" class="form-select">
                        <option>Available</option>
                        <option>Unavailable</option>
                    </select>
                </div>
            </div>

            <div class="mt-3">
                <button id="saveFacility" type="submit" class="btn btn-primary">
                    Add facility
                </button>
                <button type="button" class="btn btn-outline-secondary" onclick="cancelEdit()">
                    Cancel
                </button>
            </div>
        </form>

        <h2 class="h5">Facilities</h2>

        <% if (message != null) { %>
            <p class="alert alert-info"><%= escapeHtml(message) %></p>
        <% } %>

        <div class="table-responsive">
            <table class="table table-bordered align-middle bg-white">
                <thead class="table-light">
                    <tr>
                        <th>Name</th>
                        <th>Type</th>
                        <th>Location</th>
                        <th>Capacity</th>
                        <th>Status</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <% for (String[] facility : facilities) { %>
                    <tr>
                        <td><%= escapeHtml(facility[1]) %></td>
                        <td><%= escapeHtml(facility[2]) %></td>
                        <td><%= escapeHtml(facility[3]) %></td>
                        <td><%= escapeHtml(facility[4]) %></td>
                        <td><%= escapeHtml(facility[5]) %></td>
                        <td>
                            <button type="button"
                                    class="btn btn-outline-primary btn-sm"
                                    data-id="<%= escapeHtml(facility[0]) %>"
                                    onclick="editFacility(this)">Edit</button>
                        </td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
        </div>
    </main>

    <script>
        function editFacility(button) {
            const row = button.closest("tr");

            document.getElementById("facilityId").value = button.dataset.id;
            document.getElementById("facilityName").value = row.cells[0].textContent;
            document.getElementById("facilityType").value = row.cells[1].textContent;
            document.getElementById("facilityLocation").value = row.cells[2].textContent;
            document.getElementById("facilityCapacity").value = row.cells[3].textContent;
            document.getElementById("facilityStatus").value = row.cells[4].textContent;

            document.getElementById("formTitle").textContent = "Edit facility";
            document.getElementById("saveFacility").textContent = "Save changes";
        }

        function cancelEdit() {
            document.getElementById("facilityForm").reset();
            document.getElementById("facilityId").value = "";
            document.getElementById("formTitle").textContent = "Add a facility";
            document.getElementById("saveFacility").textContent = "Add facility";
        }
    </script>
</body>
</html>