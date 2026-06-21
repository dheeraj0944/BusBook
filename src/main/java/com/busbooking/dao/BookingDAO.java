package com.busbooking.dao;

import com.busbooking.model.Booking;
import com.busbooking.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class BookingDAO {

    // Helper method to map ResultSet to Booking object
    private Booking mapBooking(ResultSet rs) throws SQLException {
        Booking booking = new Booking();
        booking.setBookingId(rs.getInt("booking_id"));
        booking.setUserId(rs.getInt("user_id"));
        booking.setScheduleId(rs.getInt("schedule_id"));
        booking.setBookingDate(rs.getTimestamp("booking_date"));
        booking.setTotalPassengers(rs.getInt("total_passengers"));
        booking.setTotalAmount(rs.getDouble("total_amount"));
        booking.setStatus(rs.getString("status"));
        // Extra display fields from JOIN
        try { booking.setSource(rs.getString("source")); } catch (SQLException e) {}
        try { booking.setDestination(rs.getString("destination")); } catch (SQLException e) {}
        try { booking.setTravelDate(rs.getString("travel_date")); } catch (SQLException e) {}
        try { booking.setDepartureTime(rs.getString("departure_time")); } catch (SQLException e) {}
        try { booking.setArrivalTime(rs.getString("arrival_time")); } catch (SQLException e) {}
        try { booking.setBusName(rs.getString("bus_name")); } catch (SQLException e) {}
        try { booking.setBusNumber(rs.getString("bus_number")); } catch (SQLException e) {}
        try { booking.setBusType(rs.getString("bus_type")); } catch (SQLException e) {}
        try { booking.setUserFullName(rs.getString("full_name")); } catch (SQLException e) {}
        try { booking.setUserEmail(rs.getString("email")); } catch (SQLException e) {}
        try { booking.setUserPhone(rs.getString("phone")); } catch (SQLException e) {}
        return booking;
    }

    // 1. Create a new booking and return generated booking ID
    public int createBooking(Booking booking) {
        String sql = "INSERT INTO bookings (user_id, schedule_id, total_passengers, total_amount, status) VALUES (?, ?, ?, ?, 'CONFIRMED')";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql, Statement.RETURN_GENERATED_KEYS)) {

            ps.setInt(1, booking.getUserId());
            ps.setInt(2, booking.getScheduleId());
            ps.setInt(3, booking.getTotalPassengers());
            ps.setDouble(4, booking.getTotalAmount());

            int rows = ps.executeUpdate();
            if (rows > 0) {
                ResultSet rs = ps.getGeneratedKeys();
                if (rs.next()) {
                    return rs.getInt(1); // return generated booking ID
                }
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return -1; // return -1 if booking failed
    }

    // 2. Get booking by ID (with JOIN)
    public Booking getBookingById(int bookingId) {
        String sql = "SELECT b.*, s.travel_date, s.departure_time, s.arrival_time, " +
                     "bus.bus_name, bus.bus_number, bus.bus_type, " +
                     "r.source, r.destination, " +
                     "u.full_name, u.email, u.phone " +
                     "FROM bookings b " +
                     "JOIN schedules s ON b.schedule_id = s.schedule_id " +
                     "JOIN buses bus ON s.bus_id = bus.bus_id " +
                     "JOIN routes r ON s.route_id = r.route_id " +
                     "JOIN users u ON b.user_id = u.user_id " +
                     "WHERE b.booking_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, bookingId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                return mapBooking(rs);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    // 3. Get all bookings by user ID (for My Bookings page)
    public List<Booking> getBookingsByUserId(int userId) {
        List<Booking> bookings = new ArrayList<>();
        String sql = "SELECT b.*, s.travel_date, s.departure_time, s.arrival_time, " +
                     "bus.bus_name, bus.bus_number, bus.bus_type, " +
                     "r.source, r.destination " +
                     "FROM bookings b " +
                     "JOIN schedules s ON b.schedule_id = s.schedule_id " +
                     "JOIN buses bus ON s.bus_id = bus.bus_id " +
                     "JOIN routes r ON s.route_id = r.route_id " +
                     "WHERE b.user_id = ? " +
                     "ORDER BY b.booking_date DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, userId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                bookings.add(mapBooking(rs));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return bookings;
    }

    // 4. Get all bookings (for admin)
    public List<Booking> getAllBookings() {
        List<Booking> bookings = new ArrayList<>();
        String sql = "SELECT b.*, s.travel_date, s.departure_time, s.arrival_time, " +
                     "bus.bus_name, bus.bus_number, bus.bus_type, " +
                     "r.source, r.destination, " +
                     "u.full_name, u.email, u.phone " +
                     "FROM bookings b " +
                     "JOIN schedules s ON b.schedule_id = s.schedule_id " +
                     "JOIN buses bus ON s.bus_id = bus.bus_id " +
                     "JOIN routes r ON s.route_id = r.route_id " +
                     "JOIN users u ON b.user_id = u.user_id " +
                     "ORDER BY b.booking_date DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                bookings.add(mapBooking(rs));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return bookings;
    }

    // 5. Cancel a booking
    public boolean cancelBooking(int bookingId) {
        String sql = "UPDATE bookings SET status = 'CANCELLED' WHERE booking_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, bookingId);
            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // 6. Get total number of bookings (for admin dashboard)
    public int getTotalBookings() {
        String sql = "SELECT COUNT(*) FROM bookings";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getInt(1);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0;
    }

    // 7. Get total revenue (for admin dashboard)
    public double getTotalRevenue() {
        String sql = "SELECT SUM(total_amount) FROM bookings WHERE status = 'CONFIRMED'";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return rs.getDouble(1);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return 0.0;
    }
}