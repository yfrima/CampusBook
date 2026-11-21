<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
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
        <a href="adminDashboard.jsp">Back to admin dashboard</a>
        <h1 class="h2 mt-3">Manage Facilities</h1>
        <p class="text-secondary">Preview only. Changes reset when you reload the page.</p>

        <form id="facilityForm" class="card border-0 shadow-sm p-4 mb-4">
            <h2 id="formTitle" class="h5 mb-3">Add a facility</h2>

            <div class="row g-3">
                <div class="col-12 col-md-6">
                    <label for="facilityName" class="form-label">Facility name</label>
                    <input id="facilityName" name="facilityName" class="form-control"
                           required pattern=".*\S.*">
                </div>
                <div class="col-12 col-md-6">
                    <label for="facilityType" class="form-label">Type</label>
                    <select id="facilityType" name="type" class="form-select">
                        <option>Study room</option>
                        <option>Computer lab</option>
                    </select>
                </div>
                <div class="col-12 col-md-6">
                    <label for="facilityLocation" class="form-label">Location</label>
                    <input id="facilityLocation" name="location" class="form-control"
                           required pattern=".*\S.*">
                </div>
                <div class="col-6 col-md-3">
                    <label for="facilityCapacity" class="form-label">Capacity</label>
                    <input type="number" id="facilityCapacity" name="capacity"
                           class="form-control" min="1" step="1" required>
                </div>
                <div class="col-6 col-md-3">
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
                <button id="cancelEdit" type="button" class="btn btn-outline-secondary" hidden>
                    Cancel edit
                </button>
            </div>
        </form>

        <h2 class="h5">Facilities</h2>
        <p id="facilityMessage" role="status"></p>

        <div class="table-responsive">
            <table class="table table-bordered align-middle bg-white">
                <thead class="table-light">
                    <tr>
                        <th scope="col">Name</th>
                        <th scope="col">Type</th>
                        <th scope="col">Location</th>
                        <th scope="col">Capacity</th>
                        <th scope="col">Status</th>
                        <th scope="col">Action</th>
                    </tr>
                </thead>
                <tbody id="facilityList"></tbody>
            </table>
        </div>
    </main>

    <script>
        const form = document.getElementById('facilityForm');
        const formTitle = document.getElementById('formTitle');
        const saveButton = document.getElementById('saveFacility');
        const cancelButton = document.getElementById('cancelEdit');
        const list = document.getElementById('facilityList');
        const message = document.getElementById('facilityMessage');

        const fields = ['facilityName', 'type', 'location', 'capacity', 'availabilityStatus'];
        const facilities = [
            ['Study Room A', 'Study room', 'Library, Floor 2', '8', 'Available'],
            ['Computer Lab 1', 'Computer lab', 'IT Building, Floor 1', '25', 'Available']
        ];

        let editingIndex = null;

        function resetForm() {
            form.reset();
            editingIndex = null;
            formTitle.textContent = 'Add a facility';
            saveButton.textContent = 'Add facility';
            cancelButton.hidden = true;
        }

        function showFacilities() {
            list.replaceChildren();

            facilities.forEach(function (facility, index) {
                const row = list.insertRow();

                facility.forEach(function (value) {
                    row.insertCell().textContent = value;
                });

                const editButton = document.createElement('button');
                editButton.type = 'button';
                editButton.className = 'btn btn-outline-primary btn-sm';
                editButton.textContent = 'Edit';
                editButton.setAttribute('aria-label', 'Edit ' + facility[0]);

                editButton.addEventListener('click', function () {
                    editingIndex = index;
                    fields.forEach(function (field, position) {
                        form.elements.namedItem(field).value = facility[position];
                    });

                    formTitle.textContent = 'Edit facility';
                    saveButton.textContent = 'Save changes';
                    cancelButton.hidden = false;
                    form.elements.namedItem('facilityName').focus();
                });

                row.insertCell().appendChild(editButton);
            });
        }

        form.addEventListener('submit', function (event) {
            event.preventDefault();

            const facility = fields.map(function (field) {
                return form.elements.namedItem(field).value.trim();
            });

            if (editingIndex === null) {
                facilities.push(facility);
                message.textContent = 'Sample facility added.';
            } else {
                facilities[editingIndex] = facility;
                message.textContent = 'Sample facility updated.';
            }

            showFacilities();
            resetForm();
            saveButton.focus();
        });

        cancelButton.addEventListener('click', function () {
            resetForm();
            saveButton.focus();
        });

        showFacilities();
    </script>
</body>
</html>
