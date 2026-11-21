<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1">
    <title>Request Booking | CampusBook</title>
    <link rel="stylesheet"
          href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css">
</head>
<body class="bg-light">
    <main class="container py-4">
        <div class="row justify-content-center">
            <div class="col-12 col-md-8 col-lg-6">
                <a href="facilities.jsp">Back to facilities</a>
                <h1 class="h2 mt-3 mb-4">Request a Booking</h1>

                <p id="facilityError" class="alert alert-warning" role="alert" hidden>
                    Please select a facility from the facilities page.
                </p>

                <form id="bookingForm" class="card border-0 shadow-sm p-4"
                      method="post" action="${pageContext.request.contextPath}/booking">
                    <input type="hidden" id="facilityId" name="facilityId">

                    <div class="mb-3">
                        <label for="bookingDate" class="form-label">Booking date</label>
                        <input type="date" id="bookingDate" name="bookingDate"
                               class="form-control" required>
                    </div>

                    <div class="row g-3 mb-4">
                        <div class="col-12 col-sm-6">
                            <label for="startTime" class="form-label">Start time</label>
                            <input type="time" id="startTime" name="startTime"
                                   class="form-control" required>
                        </div>
                        <div class="col-12 col-sm-6">
                            <label for="endTime" class="form-label">End time</label>
                            <input type="time" id="endTime" name="endTime"
                                   class="form-control" required>
                        </div>
                    </div>

                    <button id="submitBooking" type="submit" class="btn btn-primary" disabled>
                        Submit request
                    </button>
                </form>
            </div>
        </div>
    </main>

    <script>
        const selectedFacility = new URLSearchParams(window.location.search).get('facilityId');
        const validFacility = /^[1-9][0-9]*$/.test(selectedFacility || '');

        if (validFacility) {
            document.getElementById('facilityId').value = selectedFacility;
            document.getElementById('submitBooking').disabled = false;
        } else {
            document.getElementById('facilityError').hidden = false;
        }

        const startTime = document.getElementById('startTime');
        const endTime = document.getElementById('endTime');

        function validateTimes() {
            const invalidRange = startTime.value && endTime.value
                && endTime.value <= startTime.value;

            endTime.setCustomValidity(
                invalidRange ? 'End time must be after start time.' : ''
            );
        }

        startTime.addEventListener('input', validateTimes);
        endTime.addEventListener('input', validateTimes);
    </script>
</body>
</html>
