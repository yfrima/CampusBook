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

                <form class="card border-0 shadow-sm p-4"
      method="post" action="${pageContext.request.contextPath}/BookingServlet">

    <div class="mb-3">
        <label for="studentName" class="form-label">Student name</label>
        <input id="studentName" name="StudentNAME" class="form-control" required>
    </div>

    <div class="mb-3">
        <label for="studentId" class="form-label">Student ID</label>
        <input id="studentId" name="StudentID" class="form-control" required>
    </div>

    <div class="mb-3">
        <label for="major" class="form-label">Major</label>
        <input id="major" name="major" class="form-control" required>
    </div>

    <div class="mb-3">
        <label for="roomNumber" class="form-label">Room number</label>
        <input id="roomNumber" name="roomNUM" class="form-control" required>
    </div>

    <div class="mb-3">
        <label for="bookingDate" class="form-label">Booking date</label>
        <input type="date" id="bookingDate" name="bookingDATE"
               class="form-control" required>
    </div>

    <div class="mb-4">
        <label for="session" class="form-label">Session</label>
        <input id="session" name="session" class="form-control" required>
    </div>

    <button type="submit" class="btn btn-primary">Submit request</button>
</form>
            </div>
        </div>
    </main>

  
</body>
</html>
