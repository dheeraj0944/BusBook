package com.busbooking.dao;

import com.busbooking.model.Bus;
import com.busbooking.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class BusDAO {

    // 1. Add a new bus
    public boolean addBus(Bus bus) {
        String sql = "INSERT INTO buses (bus_name, bus_number, bus_type, total_seats, bus_image) VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, bus.getBusName());
            ps.setString(2, bus.getBusNumber());
            ps.setString(3, bus.getBusType());
            ps.setInt(4, bus.getTotalSeats());
            ps.setString(5, bus.getBusImage());

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // 2. Update a bus
    public boolean updateBus(Bus bus) {
        String sql = "UPDATE buses SET bus_name = ?, bus_number = ?, bus_type = ?, total_seats = ?, bus_image = ? WHERE bus_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, bus.getBusName());
            ps.setString(2, bus.getBusNumber());
            ps.setString(3, bus.getBusType());
            ps.setInt(4, bus.getTotalSeats());
            ps.setString(5, bus.getBusImage());
            ps.setInt(6, bus.getBusId());

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // 3. Delete a bus
    public boolean deleteBus(int busId) {
        String sql = "DELETE FROM buses WHERE bus_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, busId);
            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // 4. Get bus by ID
    private Bus mapBus(ResultSet rs) throws SQLException {
        Bus bus = new Bus();
        bus.setBusId(rs.getInt("bus_id"));
        bus.setBusName(rs.getString("bus_name"));
        bus.setBusNumber(rs.getString("bus_number"));
        bus.setBusType(rs.getString("bus_type"));
        bus.setTotalSeats(rs.getInt("total_seats"));
        try { bus.setBusImage(rs.getString("bus_image")); } catch (SQLException e) {}
        try { bus.setAmenities(rs.getString("amenities")); } catch (SQLException e) {}
        try { bus.setHasRefreshStop(rs.getInt("has_refresh_stop") == 1); } catch (SQLException e) {}
        try { bus.setRefreshStopLocation(rs.getString("refresh_stop_location")); } catch (SQLException e) {}
        try { bus.setRefreshStopTime(rs.getString("refresh_stop_time")); } catch (SQLException e) {}
        try { bus.setRating(rs.getDouble("rating")); } catch (SQLException e) {}
        try { bus.setTotalReviews(rs.getInt("total_reviews")); } catch (SQLException e) {}
        return bus;
    }

    public Bus getBusById(int busId) {
        String sql = "SELECT * FROM buses WHERE bus_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, busId);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) return mapBus(rs);
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public List<Bus> getAllBuses() {
        List<Bus> buses = new ArrayList<>();
        String sql = "SELECT * FROM buses ORDER BY bus_id";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ResultSet rs = ps.executeQuery();
            while (rs.next()) buses.add(mapBus(rs));
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return buses;
    }
    // 6. Check if bus number already exists
    public boolean busNumberExists(String busNumber) {
        String sql = "SELECT * FROM buses WHERE bus_number = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, busNumber);
            ResultSet rs = ps.executeQuery();
            return rs.next();

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}