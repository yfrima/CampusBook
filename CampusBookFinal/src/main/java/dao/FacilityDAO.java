/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */

package dao;

import java.sql.ResultSet;
import java.util.ArrayList;
import util.DBConnection;

import java.sql.Connection;

import java.sql.PreparedStatement;

import java.sql.SQLException;

import java.util.List;

public class FacilityDAO {

    public boolean addFacility(String name, String type,
        String location, int capacity, String status) {

    String sql = "INSERT INTO Facilities "
            + "(facility_name, facility_type, location, "
            + "capacity, availability_status) "
            + "VALUES (?, ?, ?, ?, ?)";

    try (Connection con = DBConnection.getConnection();
         PreparedStatement ps = con.prepareStatement(sql)) {

        ps.setString(1, name);
        ps.setString(2, type);
        ps.setString(3, location);
        ps.setInt(4, capacity);
        ps.setString(5, status);

        return ps.executeUpdate() > 0;

    } catch (SQLException e) {
        e.printStackTrace();
        return false;
    }
}

    public List<String[]> getAllFacilities() {

        List<String[]> facilities = new ArrayList<>();

        String sql = "SELECT * FROM Facilities";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                facilities.add(new String[]{
                    String.valueOf(rs.getInt("facility_id")),
                    rs.getString("facility_name"),
                    rs.getString("facility_type"),
                    rs.getString("location"),
                    String.valueOf(rs.getInt("capacity")),
                    rs.getString("availability_status")
                });
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }

        return facilities;
    }

 
    public boolean updateFacility(int id, String name,
            String type, String location, int capacity,
            String status) {

        String sql = "UPDATE Facilities SET facility_name=?, "
                + "facility_type=?, location=?, capacity=?, "
                + "availability_status=? WHERE facility_id=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, name);
            ps.setString(2, type);
            ps.setString(3, location);
            ps.setInt(4, capacity);
            ps.setString(5, status);
            ps.setInt(6, id);

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

  
    public boolean deleteFacility(int id) {

        String sql = "DELETE FROM Facilities WHERE facility_id=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, id);

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}
