<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Student Dashboard | CampusBook</title>
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
</head>
<body class="bg-light">
    <header class="bg-white border-bottom">
        <div class="container py-3 d-flex justify-content-between align-items-center">
            <span class="fw-bold text-primary">CampusBook</span>

            <form method="post" action="${pageContext.request.contextPath}/logout">
                <button type="submit" class="btn btn-outline-secondary btn-sm">
                    Log out
                </button>
            </form>
        </div>
    </header>

    <main class="container py-5">
        <h1 class="h2 mb-4">Student Dashboard</h1>

        <div class="row g-3">
            <div class="col-12 col-md-6">
                <div class="card h-100 border-0 shadow-sm">
                    <div class="card-body p-4">
                        <h2 class="h5">Campus Facilities</h2>
                        <p>Find a room or lab and request a booking.</p>
                        <a class="btn btn-primary" href="${pageContext.request.contextPath}/facilities.jsp">
                            Browse facilities
                        </a>
                    </div>
                </div>
            </div>

            <div class="col-12 col-md-6">
                <div class="card h-100 border-0 shadow-sm">
                    <div class="card-body p-4">
                        <h2 class="h5">My Bookings</h2>
                        <p>Check the status of your booking requests.</p>
                        <a class="btn btn-outline-primary" href="${pageContext.request.contextPath}/student/viewBookings">
                            View my bookings
                        </a>
                    </div>
                </div>
            </div>
        </div>
    </main>
</body>
</html>
