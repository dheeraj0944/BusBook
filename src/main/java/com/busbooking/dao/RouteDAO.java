package com.busbooking.dao;

import com.busbooking.model.Route;
import com.busbooking.util.DBConnection;

import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class RouteDAO {

    // 1. Add a new route
    public boolean addRoute(Route route) {
        String sql = "INSERT INTO routes (source, destination, distance_km) VALUES (?, ?, ?)";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, route.getSource());
            ps.setString(2, route.getDestination());
            ps.setDouble(3, route.getDistanceKm());

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // 2. Update a route
    public boolean updateRoute(Route route) {
        String sql = "UPDATE routes SET source = ?, destination = ?, distance_km = ? WHERE route_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, route.getSource());
            ps.setString(2, route.getDestination());
            ps.setDouble(3, route.getDistanceKm());
            ps.setInt(4, route.getRouteId());

            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // 3. Delete a route
    public boolean deleteRoute(int routeId) {
        String sql = "DELETE FROM routes WHERE route_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, routeId);
            return ps.executeUpdate() > 0;

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // 4. Get route by ID
    public Route getRouteById(int routeId) {
        String sql = "SELECT * FROM routes WHERE route_id = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, routeId);
            ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                Route route = new Route();
                route.setRouteId(rs.getInt("route_id"));
                route.setSource(rs.getString("source"));
                route.setDestination(rs.getString("destination"));
                route.setDistanceKm(rs.getDouble("distance_km"));
                return route;
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return null;
    }

    // 5. Get all routes
    public List<Route> getAllRoutes() {
        List<Route> routes = new ArrayList<>();
        String sql = "SELECT * FROM routes ORDER BY route_id";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                Route route = new Route();
                route.setRouteId(rs.getInt("route_id"));
                route.setSource(rs.getString("source"));
                route.setDestination(rs.getString("destination"));
                route.setDistanceKm(rs.getDouble("distance_km"));
                routes.add(route);
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return routes;
    }

    // 6. Check if route already exists
    public boolean routeExists(String source, String destination) {
        String sql = "SELECT * FROM routes WHERE source = ? AND destination = ?";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, source);
            ps.setString(2, destination);
            ResultSet rs = ps.executeQuery();
            return rs.next();

        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }

    // 7. Get all unique sources (for home page search dropdown)
    public List<String> getAllSources() {
        List<String> sources = new ArrayList<>();
        String sql = "SELECT DISTINCT source FROM routes ORDER BY source";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                sources.add(rs.getString("source"));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return sources;
    }

    // 8. Get all unique destinations (for home page search dropdown)
    public List<String> getAllDestinations() {
        List<String> destinations = new ArrayList<>();
        String sql = "SELECT DISTINCT destination FROM routes ORDER BY destination";
        try (Connection conn = DBConnection.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ResultSet rs = ps.executeQuery();
            while (rs.next()) {
                destinations.add(rs.getString("destination"));
            }

        } catch (SQLException e) {
            e.printStackTrace();
        }
        return destinations;
    }
}