package com.busbooking.dao;

import com.busbooking.model.Schedule;
import com.busbooking.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class ScheduleDAO {

    // Helper method to map ResultSet to Schedule object
	private Schedule mapSchedule(ResultSet rs) throws SQLException {
	    Schedule schedule = new Schedule();
	    schedule.setScheduleId(rs.getInt("schedule_id"));
	    schedule.setBusId(rs.getInt("bus_id"));
	    schedule.setRouteId(rs.getInt("route_id"));
	    schedule.setTravelDate(rs.getDate("travel_date"));
	    schedule.setDepartureTime(rs.getTime("departure_time"));
	    schedule.setArrivalTime(rs.getTime("arrival_time"));
	    schedule.setFare(rs.getDouble("fare"));
	    schedule.setAvailableSeats(rs.getInt("available_seats"));
	    try { schedule.setBusName(rs.getString("bus_name")); } catch (SQLException e) {}
	    try { schedule.setBusNumber(rs.getString("bus_number")); } catch (SQLException e) {}
	    try { schedule.setBusType(rs.getString("bus_type")); } catch (SQLException e) {}
	    try { schedule.setBusImage(rs.getString("bus_image")); } catch (SQLException e) {}
	    try { schedule.setSource(rs.getString("source")); } catch (SQLException e) {}
	    try { schedule.setDestination(rs.getString("destination")); } catch (SQLException e) {}
	    try { schedule.setAmenities(rs.getString("amenities")); } catch (SQLException e) {}
	    try { schedule.setHasRefreshStop(rs.getInt("has_refresh_stop") == 1); } catch (SQLException e) {}
	    try { schedule.setRefreshStopLocation(rs.getString("refresh_stop_location")); } catch (SQLException e) {}
	    try { schedule.setRefreshStopTime(rs.getString("refresh_stop_time")); } catch (SQLException e) {}
	    try { schedule.setRating(rs.getDouble("rating")); } catch (SQLException e) {}
	    try { schedule.setTotalReviews(rs.getInt("total_reviews")); } catch (SQLException e) {}
	    return schedule;
	}

    // 1. Add a new schedule
    public boolean addSchedule(Schedule schedule) {
        String sql = "INSERT INTO schedules (bus_id, route_id, travel_date, departure_time, arrival_time, fare, available_seats) VALUES (?, ?, ?, ?, ?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, schedule.getBusId());
            ps.setInt(2, schedule.getRouteId());
            ps.setDate(3, schedule.getTravelDate());
            ps.setTime(4, schedule.getDepartureTime());
            ps.setTime(5, schedule.getArrivalTime());
            ps.setDouble(6, schedule.getFare());
            ps.setInt(7, schedule.getAvailableSeats());

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // 2. Update a schedule
    public boolean updateSchedule(Schedule schedule) {
        String sql = "UPDATE schedules SET bus_id = ?, route_id = ?, travel_date = ?, departure_time = ?, arrival_time = ?, fare = ?, available_seats = ? WHERE schedule_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, schedule.getBusId());
            ps.setInt(2, schedule.getRouteId());
            ps.setDate(3, schedule.getTravelDate());
            ps.setTime(4, schedule.getDepartureTime());
            ps.setTime(5, schedule.getArrivalTime());
            ps.setDouble(6, schedule.getFare());
            ps.setInt(7, schedule.getAvailableSeats());
            ps.setInt(8, schedule.getScheduleId());

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // 3. Delete a schedule
    public boolean deleteSchedule(int scheduleId) {
        String sql = "DELETE FROM schedules WHERE schedule_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, scheduleId);
            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // 4. Get schedule by ID (with JOIN)
    public Schedule getScheduleById(int scheduleId) {
    	String sql = "SELECT s.*, b.bus_name, b.bus_number, b.bus_type, " +
                "b.bus_image, b.amenities, b.has_refresh_stop, b.refresh_stop_location, " +
                "b.refresh_stop_time, b.rating, b.total_reviews, " +
                "r.source, r.destination " +
                "FROM schedules s " +
                "JOIN buses b ON s.bus_id = b.bus_id " +
                "JOIN routes r ON s.route_id = r.route_id " +
                "WHERE s.schedule_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, scheduleId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                return mapSchedule(rs);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    // 5. Search schedules by source, destination and travel date
    public List<Schedule> searchSchedules(String source, String destination, String travelDate) {
        List<Schedule> schedules = new ArrayList<>();
        String sql = "SELECT s.*, b.bus_name, b.bus_number, b.bus_type, " +
                "b.bus_image, b.amenities, b.has_refresh_stop, b.refresh_stop_location, " +
                "b.refresh_stop_time, b.rating, b.total_reviews, " +
                "r.source, r.destination " +
                "FROM schedules s " +
                "JOIN buses b ON s.bus_id = b.bus_id " +
                "JOIN routes r ON s.route_id = r.route_id " +
                "WHERE r.source = ? AND r.destination = ? " +
                "AND s.travel_date = ? AND s.available_seats > 0 " +
                "ORDER BY s.departure_time";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, source);
            ps.setString(2, destination);
            ps.setDate(3, Date.valueOf(travelDate));

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                schedules.add(mapSchedule(rs));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return schedules;
    }

    // 6. Get all schedules (for admin)
    public List<Schedule> getAllSchedules() {
        List<Schedule> schedules = new ArrayList<>();
        String sql = "SELECT s.*, b.bus_name, b.bus_number, b.bus_type, " +
                "b.bus_image, b.amenities, b.has_refresh_stop, b.refresh_stop_location, " +
                "b.refresh_stop_time, b.rating, b.total_reviews, " +
                "r.source, r.destination " +
                "FROM schedules s " +
                "JOIN buses b ON s.bus_id = b.bus_id " +
                "JOIN routes r ON s.route_id = r.route_id " +
                "ORDER BY s.travel_date, s.departure_time";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                schedules.add(mapSchedule(rs));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return schedules;
    }

    // 7. Update available seats after booking
    public boolean updateAvailableSeats(int scheduleId, int seatsBooked) {
        String sql = "UPDATE schedules SET available_seats = available_seats - ? WHERE schedule_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, seatsBooked);
            ps.setInt(2, scheduleId);

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // 8. Restore available seats after cancellation
    public boolean restoreAvailableSeats(int scheduleId, int seatsCancelled) {
        String sql = "UPDATE schedules SET available_seats = available_seats + ? WHERE schedule_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, seatsCancelled);
            ps.setInt(2, scheduleId);

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}