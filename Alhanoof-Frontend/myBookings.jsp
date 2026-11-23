<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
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
        <a href="studentDashboard.jsp">Back to dashboard</a>
        <h1 class="h2 mt-3 mb-3">My Bookings</h1>
        <p class="text-secondary">Sample bookings for preview.</p>

        <p id="bookingMessage" role="status"></p>

        <div class="table-responsive">
            <table class="table table-bordered align-middle bg-white">
                <caption class="visually-hidden">Your booking requests and statuses</caption>
                <thead class="table-light">
                    <tr>
                        <th scope="col">Facility</th>
                        <th scope="col">Date</th>
                        <th scope="col">Time</th>
                        <th scope="col">Status</th>
                        <th scope="col">Action</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <th scope="row">Study Room A</th>
                        <td>25 Nov 2026</td>
                        <td>10:00–11:00</td>
                        <td>
                            <span id="bookingStatus" class="badge text-bg-warning">
                                Pending
                            </span>
                        </td>
                        <td>
                            <button id="cancelBooking" type="button"
                                    class="btn btn-outline-danger btn-sm">
                                Cancel booking
                            </button>
                        </td>
                    </tr>
                    <tr>
                        <th scope="row">Computer Lab 1</th>
                        <td>26 Nov 2026</td>
                        <td>13:00–14:00</td>
                        <td><span class="badge text-bg-success">Approved</span></td>
                        <td>—</td>
                    </tr>
                </tbody>
            </table>
        </div>
    </main>

    <script>
        const cancelButton = document.getElementById('cancelBooking');
        const bookingStatus = document.getElementById('bookingStatus');
        const bookingMessage = document.getElementById('bookingMessage');

        cancelButton.addEventListener('click', function () {
            if (!window.confirm('Cancel this sample booking?')) {
                return;
            }

            bookingStatus.textContent = 'Cancelled';
            bookingStatus.classList.replace('text-bg-warning', 'text-bg-secondary');
            cancelButton.disabled = true;
            bookingMessage.textContent = 'Sample booking cancelled.';
        });
    </script>
</body>
</html>
