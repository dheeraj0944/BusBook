package com.busbooking.dao;

import com.busbooking.model.Review;
import com.busbooking.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ReviewDAO {

    public boolean addReview(Review review) {
        String sql = "INSERT INTO reviews (bus_id, user_id, booking_id, rating, review_text) VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, review.getBusId());
            ps.setInt(2, review.getUserId());
            ps.setInt(3, review.getBookingId());
            ps.setInt(4, review.getRating());
            ps.setString(5, review.getReviewText());
            boolean result = ps.executeUpdate() > 0;
            if (result) updateBusRating(review.getBusId());
            return result;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<Review> getReviewsByBusId(int busId) {
        List<Review> reviews = new ArrayList<>();
        String sql = "SELECT r.*, u.full_name FROM reviews r " +
                     "JOIN users u ON r.user_id = u.user_id " +
                     "WHERE r.bus_id = ? ORDER BY r.review_date DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, busId);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Review review = new Review();
                review.setReviewId(rs.getInt("review_id"));
                review.setBusId(rs.getInt("bus_id"));
                review.setUserId(rs.getInt("user_id"));
                review.setBookingId(rs.getInt("booking_id"));
                review.setRating(rs.getInt("rating"));
                review.setReviewText(rs.getString("review_text"));
                review.setReviewDate(rs.getTimestamp("review_date"));
                review.setUserName(rs.getString("full_name"));
                reviews.add(review);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return reviews;
    }

    public boolean hasUserReviewed(int userId, int bookingId) {
        String sql = "SELECT * FROM reviews WHERE user_id = ? AND booking_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, userId);
            ps.setInt(2, bookingId);
            return ps.executeQuery().next();
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    private void updateBusRating(int busId) {
        String sql = "UPDATE buses SET rating = " +
                     "(SELECT AVG(rating) FROM reviews WHERE bus_id = ?), " +
                     "total_reviews = " +
                     "(SELECT COUNT(*) FROM reviews WHERE bus_id = ?) " +
                     "WHERE bus_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, busId);
            ps.setInt(2, busId);
            ps.setInt(3, busId);
            ps.executeUpdate();
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }

    public List<Review> getAllReviews() {
        List<Review> reviews = new ArrayList<>();
        String sql = "SELECT r.*, u.full_name, b.bus_name FROM reviews r " +
                     "JOIN users u ON r.user_id = u.user_id " +
                     "JOIN buses b ON r.bus_id = b.bus_id " +
                     "ORDER BY r.review_date DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Review review = new Review();
                review.setReviewId(rs.getInt("review_id"));
                review.setBusId(rs.getInt("bus_id"));
                review.setUserId(rs.getInt("user_id"));
                review.setRating(rs.getInt("rating"));
                review.setReviewText(rs.getString("review_text"));
                review.setReviewDate(rs.getTimestamp("review_date"));
                review.setUserName(rs.getString("full_name"));
                review.setBusName(rs.getString("bus_name"));
                reviews.add(review);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return reviews;
    }
}