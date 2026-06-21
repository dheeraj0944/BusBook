package com.busbooking.dao;

import com.busbooking.model.Cancellation;
import com.busbooking.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CancellationDAO {

    // 1. Add a new cancellation record
    public boolean addCancellation(Cancellation cancellation) {
        String sql = "INSERT INTO cancellations (booking_id, refund_amount, reason) VALUES (?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, cancellation.getBookingId());
            ps.setDouble(2, cancellation.getRefundAmount());
            ps.setString(3, cancellation.getReason());

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // 2. Get cancellation by booking ID
    public Cancellation getCancellationByBookingId(int bookingId) {
        String sql = "SELECT * FROM cancellations WHERE booking_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, bookingId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                Cancellation cancellation = new Cancellation();
                cancellation.setCancellationId(rs.getInt("cancellation_id"));
                cancellation.setBookingId(rs.getInt("booking_id"));
                cancellation.setCancellationDate(rs.getTimestamp("cancellation_date"));
                cancellation.setRefundAmount(rs.getDouble("refund_amount"));
                cancellation.setReason(rs.getString("reason"));
                return cancellation;
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    // 3. Get all cancellations (for admin)
    public List<Cancellation> getAllCancellations() {
        List<Cancellation> cancellations = new ArrayList<>();
        String sql = "SELECT * FROM cancellations ORDER BY cancellation_date DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Cancellation cancellation = new Cancellation();
                cancellation.setCancellationId(rs.getInt("cancellation_id"));
                cancellation.setBookingId(rs.getInt("booking_id"));
                cancellation.setCancellationDate(rs.getTimestamp("cancellation_date"));
                cancellation.setRefundAmount(rs.getDouble("refund_amount"));
                cancellation.setReason(rs.getString("reason"));
                cancellations.add(cancellation);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return cancellations;
    }

    // 4. Get total number of cancellations (for admin dashboard)
    public int getTotalCancellations() {
        String sql = "SELECT COUNT(*) FROM cancellations";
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
}