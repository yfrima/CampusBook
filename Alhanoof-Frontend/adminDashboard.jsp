<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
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
            <form method="post" action="${pageContext.request.contextPath}/logout">
                <button type="submit" class="btn btn-outline-secondary btn-sm">Log out</button>
            </form>
        </div>
    </header>

    <main class="container py-4">
        <h1 class="h2">Admin Dashboard</h1>
        <a href="manageFacilities.jsp" class="btn btn-outline-primary mt-2 mb-4">
            Manage facilities
        </a>

        <h2 class="h5">Booking Requests</h2>
        <p class="text-secondary">Sample request for preview.</p>
        <p id="requestMessage" role="status"></p>

        <div class="table-responsive">
            <table class="table table-bordered align-middle bg-white">
                <caption class="visually-hidden">Student booking requests</caption>
                <thead class="table-light">
                    <tr>
                        <th scope="col">Student</th>
                        <th scope="col">Facility</th>
                        <th scope="col">Date</th>
                        <th scope="col">Time</th>
                        <th scope="col">Status</th>
                        <th scope="col">Action</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <th scope="row">Sample Student</th>
                        <td>Study Room A</td>
                        <td>25 Nov 2026</td>
                        <td>10:00–11:00</td>
                        <td>
                            <span id="requestStatus" class="badge text-bg-warning">Pending</span>
                        </td>
                        <td>
                            <div class="d-flex flex-wrap gap-2">
                                <button id="approveRequest" type="button"
                                        class="btn btn-success btn-sm">Approve</button>
                                <button id="rejectRequest" type="button"
                                        class="btn btn-outline-danger btn-sm">Reject</button>
                            </div>
                        </td>
                    </tr>
                </tbody>
            </table>
        </div>
    </main>

    <script>
        const approveButton = document.getElementById('approveRequest');
        const rejectButton = document.getElementById('rejectRequest');
        const requestStatus = document.getElementById('requestStatus');
        const requestMessage = document.getElementById('requestMessage');

        function updateSampleRequest(status, badgeClass) {
            requestStatus.textContent = status;
            requestStatus.classList.replace('text-bg-warning', badgeClass);
            requestMessage.textContent = 'Sample request marked as ' + status.toLowerCase() + '.';
            approveButton.disabled = true;
            rejectButton.disabled = true;
        }

        approveButton.addEventListener('click', function () {
            updateSampleRequest('Approved', 'text-bg-success');
        });

        rejectButton.addEventListener('click', function () {
            updateSampleRequest('Rejected', 'text-bg-danger');
        });
    </script>
</body>
</html>
