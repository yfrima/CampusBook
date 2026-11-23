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
            String session) {

        String sql = "INSERT INTO Bookings "
                + "(user_id, facility_id, student_id, major, "
                + "room_number, booking_date, session) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, userId);
            ps.setInt(2, facilityId);
            ps.setString(3, studentId);
            ps.setString(4, major);
            ps.setString(5, roomNumber);
            ps.setDate(6, Date.valueOf(bookingDate));
            ps.setString(7, session);

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<String[]> getBookings(int userId) {

        List<String[]> bookings = new ArrayList<>();

        String sql = "SELECT room_number, booking_date, status "
                + "FROM Bookings WHERE user_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, userId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                String room = rs.getString("room_number");
                String date = rs.getString("booking_date");
                String status = rs.getString("status");

                bookings.add(new String[]{room, date, status});
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return bookings;
    }
}
