package com.busbooking.dao;

import com.busbooking.model.Coupon;
import com.busbooking.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class CouponDAO {

    public Coupon validateCoupon(String code, double bookingAmount) {
        String sql = "SELECT * FROM coupons WHERE coupon_code = ? " +
                     "AND is_active = 1 " +
                     "AND valid_from <= CURDATE() " +
                     "AND valid_to >= CURDATE() " +
                     "AND used_count < usage_limit " +
                     "AND min_booking_amount <= ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, code.toUpperCase());
            ps.setDouble(2, bookingAmount);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                Coupon coupon = new Coupon();
                coupon.setCouponId(rs.getInt("coupon_id"));
                coupon.setCouponCode(rs.getString("coupon_code"));
                coupon.setDiscountPercent(rs.getInt("discount_percent"));
                coupon.setMaxDiscount(rs.getDouble("max_discount"));
                coupon.setMinBookingAmount(rs.getDouble("min_booking_amount"));
                coupon.setActive(rs.getBoolean("is_active"));
                return coupon;
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    public boolean incrementUsage(int couponId) {
        String sql = "UPDATE coupons SET used_count = used_count + 1 WHERE coupon_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, couponId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public List<Coupon> getAllCoupons() {
        List<Coupon> coupons = new ArrayList<>();
        String sql = "SELECT * FROM coupons ORDER BY coupon_id DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Coupon coupon = new Coupon();
                coupon.setCouponId(rs.getInt("coupon_id"));
                coupon.setCouponCode(rs.getString("coupon_code"));
                coupon.setDiscountPercent(rs.getInt("discount_percent"));
                coupon.setMaxDiscount(rs.getDouble("max_discount"));
                coupon.setMinBookingAmount(rs.getDouble("min_booking_amount"));
                coupon.setValidFrom(rs.getDate("valid_from"));
                coupon.setValidTo(rs.getDate("valid_to"));
                coupon.setActive(rs.getBoolean("is_active"));
                coupon.setUsageLimit(rs.getInt("usage_limit"));
                coupon.setUsedCount(rs.getInt("used_count"));
                coupons.add(coupon);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return coupons;
    }

    public List<Coupon> getAvailableCoupons(double bookingAmount) {
        List<Coupon> coupons = new ArrayList<>();
        String sql = "SELECT * FROM coupons WHERE is_active = 1 " +
                     "AND valid_from <= CURDATE() " +
                     "AND valid_to >= CURDATE() " +
                     "AND used_count < usage_limit " +
                     "AND min_booking_amount <= ? " +
                     "ORDER BY discount_percent DESC, max_discount DESC";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setDouble(1, bookingAmount);
            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Coupon coupon = new Coupon();
                coupon.setCouponId(rs.getInt("coupon_id"));
                coupon.setCouponCode(rs.getString("coupon_code"));
                coupon.setDiscountPercent(rs.getInt("discount_percent"));
                coupon.setMaxDiscount(rs.getDouble("max_discount"));
                coupon.setMinBookingAmount(rs.getDouble("min_booking_amount"));
                coupon.setValidFrom(rs.getDate("valid_from"));
                coupon.setValidTo(rs.getDate("valid_to"));
                coupon.setActive(rs.getBoolean("is_active"));
                coupon.setUsageLimit(rs.getInt("usage_limit"));
                coupon.setUsedCount(rs.getInt("used_count"));
                coupons.add(coupon);
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }
        return coupons;
    }

    public boolean addCoupon(Coupon coupon) {
        String sql = "INSERT INTO coupons (coupon_code, discount_percent, max_discount, " +
                     "min_booking_amount, valid_from, valid_to, usage_limit, used_count, is_active) " +
                     "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, coupon.getCouponCode().trim().toUpperCase());
            ps.setInt(2, coupon.getDiscountPercent());
            ps.setDouble(3, coupon.getMaxDiscount());
            ps.setDouble(4, coupon.getMinBookingAmount());
            ps.setDate(5, coupon.getValidFrom());
            ps.setDate(6, coupon.getValidTo());
            ps.setInt(7, coupon.getUsageLimit());
            ps.setInt(8, 0);
            ps.setBoolean(9, true);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    public boolean toggleCouponStatus(int couponId) {
        String sql = "UPDATE coupons SET is_active = NOT is_active WHERE coupon_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, couponId);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}