/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Date;
import java.util.ArrayList;
import java.util.List;
import util.DBConnection;

public class BookingDAO {


    public boolean addBooking(int userId, int facilityId,
        String studentId, String major,
        String roomNumber, String bookingDate,
        String startTime, String endTime) {

    String sql = "INSERT INTO Bookings "
        + "(user_id, facility_id, student_id, major, "
        + "room_number, booking_date, start_time, end_time) "
        + "SELECT ?, facility_id, ?, ?, ?, ?, ?, ? "
        + "FROM Facilities WHERE facility_id = ? "
        + "AND availability_status = 'Available'";

    try (Connection con = DBConnection.getConnection();
         PreparedStatement ps = con.prepareStatement(sql)) {

        ps.setInt(1, userId);
        ps.setString(2, studentId);
        ps.setString(3, major);
        ps.setString(4, roomNumber);
        ps.setDate(5, Date.valueOf(bookingDate));
        ps.setTime(6, java.sql.Time.valueOf(startTime + ":00"));
        ps.setTime(7, java.sql.Time.valueOf(endTime + ":00"));
        ps.setInt(8, facilityId);

        return ps.executeUpdate() > 0;

    } catch (SQLException e) {
        e.printStackTrace();
        return false;
    }
}
   
   public List<String[]> getBookings(int userId) {
    List<String[]> bookings = new ArrayList<>();

    String sql = "SELECT room_number, booking_date, start_time, end_time, status, booking_id "
        + "FROM Bookings WHERE user_id = ?";

    try (Connection con = DBConnection.getConnection();
         PreparedStatement ps = con.prepareStatement(sql)) {

        ps.setInt(1, userId);
        ResultSet rs = ps.executeQuery();

        while (rs.next()) {
            String room = rs.getString("room_number");
            String date = rs.getString("booking_date");
            String start = rs.getString("start_time");
            String end = rs.getString("end_time");
            String status = rs.getString("status");

            bookings.add(new String[]{room, date, start, end, status,
    rs.getString("booking_id")});
        }

    } catch (SQLException e) {
        e.printStackTrace();
    }

    return bookings;
}
   
   
    public List<String[]> getAllBookings() {

    List<String[]> bookings = new ArrayList<>();

    String sql = "SELECT b.booking_id, u.full_name, "
            + "f.facility_name, b.booking_date, "
            + "CONCAT(b.start_time, ' - ', b.end_time) AS booking_time, b.status "
            + "FROM Bookings b "
            + "JOIN Users u ON b.user_id = u.user_id "
            + "JOIN Facilities f ON b.facility_id = f.facility_id";

    try (Connection con = DBConnection.getConnection();
         PreparedStatement ps = con.prepareStatement(sql);
         ResultSet rs = ps.executeQuery()) {

        while (rs.next()) {
            bookings.add(new String[]{
                rs.getString("booking_id"),
                rs.getString("full_name"),
                rs.getString("facility_name"),
                rs.getString("booking_date"),
                rs.getString("booking_time"),
                rs.getString("status")
            });
        }

    } catch (SQLException e) {
        e.printStackTrace();
    }

    return bookings;
}

public boolean updateBookingStatus(int bookingId, String status) {

    if (!"Approved".equals(status) && !"Rejected".equals(status))
        return false;

    String sql = "UPDATE Bookings SET status = ? "
            + "WHERE booking_id = ? AND status = 'Pending'";

    String conflict = "SELECT b.booking_id FROM Bookings b "
            + "JOIN Bookings r ON b.facility_id = r.facility_id "
            + "AND b.booking_date = r.booking_date "
            + "WHERE r.booking_id = ? "
            + "AND b.status = 'Approved' "
            + "AND b.start_time < r.end_time "
            + "AND b.end_time > r.start_time";

    try (Connection con = DBConnection.getConnection()) {

        con.setAutoCommit(false);

        try {
            String lock = "SELECT f.facility_id FROM Facilities f "
                    + "JOIN Bookings b ON f.facility_id = b.facility_id "
                    + "WHERE b.booking_id = ? FOR UPDATE";

            try (PreparedStatement ps = con.prepareStatement(lock)) {
                ps.setInt(1, bookingId);
                ps.executeQuery().close();
            }

            if ("Approved".equals(status)) {
                try (PreparedStatement ps = con.prepareStatement(conflict)) {
                    ps.setInt(1, bookingId);
                    ResultSet rs = ps.executeQuery();

                    if (rs.next()) {
                        con.rollback();
                        return false;
                    }
                }
            }

            try (PreparedStatement ps = con.prepareStatement(sql)) {
                ps.setString(1, status);
                ps.setInt(2, bookingId);

                boolean success = ps.executeUpdate() > 0;
                con.commit();
                return success;
            }

        } catch (SQLException e) {
            con.rollback();
            throw e;
        }

    } catch (SQLException e) {
        e.printStackTrace();
        return false;
    }}


public boolean cancelBooking(int bookingId, int userId) {
    String sql = "UPDATE Bookings SET status = 'Cancelled' "
            + "WHERE booking_id = ? AND user_id = ? "
            + "AND status IN ('Pending', 'Approved') "
            + "AND TIMESTAMP(booking_date, start_time) > NOW()";

    try (Connection con = DBConnection.getConnection();
         PreparedStatement ps = con.prepareStatement(sql)) {

        ps.setInt(1, bookingId);
        ps.setInt(2, userId);

        return ps.executeUpdate() > 0;

    } catch (SQLException e) {
        e.printStackTrace();
        return false;
    }
}}