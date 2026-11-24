# CampusBook — QA Test Plan & Execution Log
**QA & Management Lead:** Mariam El Hamad  
**Course:** INT322 Web Technologies (Ajman University)  

## 1. Functional & Security Test Cases

| Test ID | Module | Test Scenario | Expected Result | Status | Tester | Date | Bug Ref |
| :--- | :--- | :--- | :--- | :--- | :--- | :--- | :--- |
| **TC-01** | Auth (`RegisterServlet`) | Valid student registration & duplicate email check | First registration succeeds; duplicate email is rejected | PENDING | Mariam | | - |
| **TC-02** | Auth (`login` / `passwordutil`) | Password hashing & invalid login rejection | Password stored as BCrypt hash (`$2a$...`); wrong password denied | PENDING | Mariam | | - |
| **TC-03** | Booking (`BookingServlet`) | Submit valid facility booking | Record inserted into `Bookings` with `status = 'Pending'` | PENDING | Mariam | | - |
| **TC-04** | Booking (`BookingServlet`) | Reject invalid time range (`end_time <= start_time`) | Blocked with validation error; no row inserted | PENDING | Mariam | | - |
| **TC-05** | Admin (`AdminBookingServlet`) | Approve non-conflicting booking | Status updates to `Approved`; visible on student dashboard | PENDING | Mariam | | - |
| **TC-06** | Admin (`AdminBookingServlet`) | Reject pending booking | Status updates to `Rejected`; visible on student dashboard | PENDING | Mariam | | - |
| **TC-07** | Conflict Detection | Block overlapping booking approval | Approval blocked with conflict error; booking stays `Pending` | PENDING | Mariam | | - |
| **TC-08** | Conflict Detection | Allow adjacent back-to-back booking | Approval succeeds when one ends at 12:00 and next starts at 12:00 | PENDING | Mariam | | - |
| **TC-09** | Security (`SecurityFilter`) | Block student from admin pages/actions | Redirected to `login.jsp` / access denied | PENDING | Mariam | | - |
| **TC-10** | Session (`logout`) | Session invalidation on logout | Session destroyed; protected pages require login again | PENDING | Mariam | | - |
| **TC-11** | Database (`schema.sql` / `data.sql`) | Fresh database setup | All tables and sample records load without SQL errors | PENDING | Mariam | | - |

## 2. Bug & Defect Tracker

| Bug ID | File / Component | Description | Severity | Fix Applied | Verified By |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **BUG-01** | *To be logged during testing* | *Describe bug found during team integration* | Medium | *Describe fix* | Mariam |
