import java.sql.Connection;
import java.sql.Date;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Time;

public class ConflictCheckDAO {

    /**
     * Checks whether an Approved booking overlaps with [newStart, newEnd]
     * on the same facility and date.
     */
    public boolean hasConflict(int facilityId, Date bookingDate, Time newStart, Time newEnd) throws SQLException {
        String sql = "SELECT COUNT(*) FROM Bookings " +
                     "WHERE facility_id = ? " +
                     "AND booking_date = ? " +
                     "AND status = 'Approved' " +
                     "AND (? < end_time AND ? > start_time)";

        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, facilityId);
            ps.setDate(2, bookingDate);
            ps.setTime(3, newStart);
            ps.setTime(4, newEnd);

            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1) > 0;
                }
            }
        }
        return false;
    }

    /**
     * Updates a booking's status to Approved or Rejected.
     */
    public boolean updateBookingStatus(int bookingId, String newStatus) throws SQLException {
        String sql = "UPDATE Bookings SET status = ? WHERE booking_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, newStatus);
            ps.setInt(2, bookingId);
            return ps.executeUpdate() > 0;
        }
    }
}
