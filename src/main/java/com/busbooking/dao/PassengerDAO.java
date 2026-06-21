package com.busbooking.dao;

import com.busbooking.model.Passenger;
import com.busbooking.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class PassengerDAO {

    // 1. Add a single passenger
    public boolean addPassenger(Passenger passenger) {
        String sql = "INSERT INTO passengers (booking_id, name, age, gender, seat_number) VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, passenger.getBookingId());
            ps.setString(2, passenger.getName());
            ps.setInt(3, passenger.getAge());
            ps.setString(4, passenger.getGender());
            ps.setString(5, passenger.getSeatNumber());

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // 2. Add multiple passengers at once (for bulk insert)
    public boolean addPassengers(List<Passenger> passengers) {
        String sql = "INSERT INTO passengers (booking_id, name, age, gender, seat_number) VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            for (Passenger passenger : passengers) {
                ps.setInt(1, passenger.getBookingId());
                ps.setString(2, passenger.getName());
                ps.setInt(3, passenger.getAge());
                ps.setString(4, passenger.getGender());
                ps.setString(5, passenger.getSeatNumber());
                ps.addBatch(); // add to batch
            }

            int[] results = ps.executeBatch(); // execute all at once

            // Check if all inserts were successful
            for (int result : results) {
                if (result <= 0) return false;
            }
            return true;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // 3. Get all passengers by booking ID
    public List<Passenger> getPassengersByBookingId(int bookingId) {
        List<Passenger> passengers = new ArrayList<>();
        String sql = "SELECT * FROM passengers WHERE booking_id = ? ORDER BY passenger_id";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, bookingId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                Passenger passenger = new Passenger();
                passenger.setPassengerId(rs.getInt("passenger_id"));
                passenger.setBookingId(rs.getInt("booking_id"));
                passenger.setName(rs.getString("name"));
                passenger.setAge(rs.getInt("age"));
                passenger.setGender(rs.getString("gender"));
                passenger.setSeatNumber(rs.getString("seat_number"));
                passengers.add(passenger);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return passengers;
    }

    // 4. Get booked seat numbers by schedule ID
    // (used to show which seats are already taken on seat selection page)
    public List<String> getBookedSeatsByScheduleId(int scheduleId) {
        List<String> bookedSeats = new ArrayList<>();
        String sql = "SELECT p.seat_number FROM passengers p " +
                     "JOIN bookings b ON p.booking_id = b.booking_id " +
                     "WHERE b.schedule_id = ? AND b.status = 'CONFIRMED'";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, scheduleId);
            ResultSet rs = ps.executeQuery();

            while (rs.next()) {
                bookedSeats.add(rs.getString("seat_number"));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return bookedSeats;
    }
}