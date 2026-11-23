<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Campus Facilities | CampusBook</title>
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
</head>
<body class="bg-light">
    <main class="container py-4">
        <a href="studentDashboard.jsp" class="link-primary">Back to dashboard</a>
        <h1 class="h2 mt-3 mb-4">Campus Facilities</h1>

        <div class="mb-4">
            <label for="facilitySearch" class="form-label">Search facilities</label>
            <input type="search" id="facilitySearch" class="form-control"
                   placeholder="Search by name, type, or location">
        </div>

        <div id="facilityList" class="row g-3">
            <div class="col-12 col-md-6" data-facility>
                <article class="card h-100 border-0 shadow-sm">
                    <div class="card-body p-4">
                        <h2 class="h5">Study Room A</h2>
                        <p class="mb-1">Study room · Library, Floor 2</p>
                        <p class="text-secondary">Capacity: 8</p>
                        <a href="booking.jsp?facilityId=1" class="btn btn-primary">
                            Request booking
                        </a>
                    </div>
                </article>
            </div>

            <div class="col-12 col-md-6" data-facility>
                <article class="card h-100 border-0 shadow-sm">
                    <div class="card-body p-4">
                        <h2 class="h5">Computer Lab 1</h2>
                        <p class="mb-1">Computer lab · IT Building, Floor 1</p>
                        <p class="text-secondary">Capacity: 25</p>
                        <a href="booking.jsp?facilityId=2" class="btn btn-primary">
                            Request booking
                        </a>
                    </div>
                </article>
            </div>
        </div>

        <p id="noResults" class="mt-3" role="status" hidden>No facilities found.</p>
    </main>

    <script>
        const searchInput = document.getElementById('facilitySearch');
        const facilities = document.querySelectorAll('[data-facility]');
        const noResults = document.getElementById('noResults');

        searchInput.addEventListener('input', function () {
            const query = searchInput.value.trim().toLowerCase();
            let matchFound = false;

            facilities.forEach(function (facility) {
                const matches = facility.textContent.toLowerCase().includes(query);
                facility.hidden = !matches;
                if (matches) {
                    matchFound = true;
                }
            });

            noResults.hidden = matchFound;
        });
    </script>
</body>
</html>
