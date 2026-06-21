package com.busbooking.servlet;

import com.busbooking.dao.BusDAO;
import com.busbooking.dao.RouteDAO;
import com.busbooking.dao.ScheduleDAO;
import com.busbooking.model.Schedule;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.Date;
import java.sql.Time;

@WebServlet("/ScheduleServlet")
public class ScheduleServlet extends HttpServlet {

    private ScheduleDAO scheduleDAO = new ScheduleDAO();
    private BusDAO busDAO = new BusDAO();
    private RouteDAO routeDAO = new RouteDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        switch (action) {
            case "add":
                addSchedule(request, response);
                break;
            case "update":
                updateSchedule(request, response);
                break;
            case "search":
                searchSchedules(request, response);
                break;
            default:
                response.sendRedirect(request.getContextPath() + "/ScheduleServlet?action=list");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if (action == null) {
            response.sendRedirect(request.getContextPath() + "/ScheduleServlet?action=list");
            return;
        }

        switch (action) {
            case "list":
                listSchedules(request, response);
                break;
            case "showAdd":
                showAddForm(request, response);
                break;
            case "showEdit":
                showEditForm(request, response);
                break;
            case "delete":
                deleteSchedule(request, response);
                break;
            case "search":
                searchSchedules(request, response);
                break;
            default:
                response.sendRedirect(request.getContextPath() + "/ScheduleServlet?action=list");
        }
    }

    // 1. List all schedules
    private void listSchedules(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!isAdminLoggedIn(request)) {
            response.sendRedirect(request.getContextPath() + "/pages/admin/adminLogin.jsp");
            return;
        }

        request.setAttribute("scheduleList", scheduleDAO.getAllSchedules());
        request.getRequestDispatcher("pages/admin/manageSchedules.jsp")
               .forward(request, response);
    }

    // 2. Show add schedule form
    private void showAddForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!isAdminLoggedIn(request)) {
            response.sendRedirect(request.getContextPath() + "/pages/admin/adminLogin.jsp");
            return;
        }

        // Pass buses and routes to populate dropdowns
        request.setAttribute("busList", busDAO.getAllBuses());
        request.setAttribute("routeList", routeDAO.getAllRoutes());
        request.getRequestDispatcher("pages/admin/addSchedule.jsp")
               .forward(request, response);
    }

    // 3. Show edit schedule form
    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!isAdminLoggedIn(request)) {
            response.sendRedirect(request.getContextPath() + "/pages/admin/adminLogin.jsp");
            return;
        }

        int scheduleId = Integer.parseInt(request.getParameter("scheduleId"));
        Schedule schedule = scheduleDAO.getScheduleById(scheduleId);

        if (schedule == null) {
            request.setAttribute("errorMessage", "Schedule not found!");
            listSchedules(request, response);
            return;
        }

        // Pass buses and routes to populate dropdowns
        request.setAttribute("schedule", schedule);
        request.setAttribute("busList", busDAO.getAllBuses());
        request.setAttribute("routeList", routeDAO.getAllRoutes());
        request.getRequestDispatcher("pages/admin/editSchedule.jsp")
               .forward(request, response);
    }

    // 4. Add a new schedule
    private void addSchedule(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!isAdminLoggedIn(request)) {
            response.sendRedirect(request.getContextPath() + "/pages/admin/adminLogin.jsp");
            return;
        }

        try {
            int busId = Integer.parseInt(request.getParameter("busId"));
            int routeId = Integer.parseInt(request.getParameter("routeId"));
            Date travelDate = Date.valueOf(request.getParameter("travelDate"));
            Time departureTime = Time.valueOf(request.getParameter("departureTime") + ":00");
            Time arrivalTime = Time.valueOf(request.getParameter("arrivalTime") + ":00");
            double fare = Double.parseDouble(request.getParameter("fare"));

            // Get total seats from bus
            int availableSeats = busDAO.getBusById(busId).getTotalSeats();

            Schedule schedule = new Schedule();
            schedule.setBusId(busId);
            schedule.setRouteId(routeId);
            schedule.setTravelDate(travelDate);
            schedule.setDepartureTime(departureTime);
            schedule.setArrivalTime(arrivalTime);
            schedule.setFare(fare);
            schedule.setAvailableSeats(availableSeats);

            boolean success = scheduleDAO.addSchedule(schedule);

            if (success) {
                request.setAttribute("successMessage", "Schedule added successfully!");
            } else {
                request.setAttribute("errorMessage", "Failed to add schedule! Please try again.");
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Invalid input! Please check all fields.");
        }

        listSchedules(request, response);
    }

    // 5. Update a schedule
    private void updateSchedule(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!isAdminLoggedIn(request)) {
            response.sendRedirect(request.getContextPath() + "/pages/admin/adminLogin.jsp");
            return;
        }

        try {
            int scheduleId = Integer.parseInt(request.getParameter("scheduleId"));
            int busId = Integer.parseInt(request.getParameter("busId"));
            int routeId = Integer.parseInt(request.getParameter("routeId"));
            Date travelDate = Date.valueOf(request.getParameter("travelDate"));
            Time departureTime = Time.valueOf(request.getParameter("departureTime") + ":00");
            Time arrivalTime = Time.valueOf(request.getParameter("arrivalTime") + ":00");
            double fare = Double.parseDouble(request.getParameter("fare"));
            int availableSeats = Integer.parseInt(request.getParameter("availableSeats"));

            Schedule schedule = new Schedule();
            schedule.setScheduleId(scheduleId);
            schedule.setBusId(busId);
            schedule.setRouteId(routeId);
            schedule.setTravelDate(travelDate);
            schedule.setDepartureTime(departureTime);
            schedule.setArrivalTime(arrivalTime);
            schedule.setFare(fare);
            schedule.setAvailableSeats(availableSeats);

            boolean success = scheduleDAO.updateSchedule(schedule);

            if (success) {
                request.setAttribute("successMessage", "Schedule updated successfully!");
            } else {
                request.setAttribute("errorMessage", "Failed to update schedule! Please try again.");
            }

        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("errorMessage", "Invalid input! Please check all fields.");
        }

        listSchedules(request, response);
    }

    // 6. Delete a schedule
    private void deleteSchedule(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!isAdminLoggedIn(request)) {
            response.sendRedirect(request.getContextPath() + "/pages/admin/adminLogin.jsp");
            return;
        }

        int scheduleId = Integer.parseInt(request.getParameter("scheduleId"));
        boolean success = scheduleDAO.deleteSchedule(scheduleId);

        if (success) {
            request.setAttribute("successMessage", "Schedule deleted successfully!");
        } else {
            request.setAttribute("errorMessage", "Failed to delete schedule! Please try again.");
        }

        listSchedules(request, response);
    }

    // 7. Search schedules (for users on home page)
    private void searchSchedules(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String source = request.getParameter("source");
        String destination = request.getParameter("destination");
        String travelDate = request.getParameter("travelDate");
        String tripType = request.getParameter("tripType");
        String returnDate = request.getParameter("returnDate");

        boolean isRoundTrip = "roundtrip".equalsIgnoreCase(tripType)
                && returnDate != null
                && !returnDate.trim().isEmpty();

        // Store search params to show on results page
        request.setAttribute("source", source);
        request.setAttribute("destination", destination);
        request.setAttribute("travelDate", travelDate);
        request.setAttribute("tripType", isRoundTrip ? "roundtrip" : "oneway");
        request.setAttribute("returnDate", returnDate);

        request.setAttribute("scheduleList", scheduleDAO.searchSchedules(source, destination, travelDate));

        if (isRoundTrip) {
            request.setAttribute("returnScheduleList",
                    scheduleDAO.searchSchedules(destination, source, returnDate));
        }

        request.getRequestDispatcher("pages/searchResults.jsp")
               .forward(request, response);
    }

    // Helper method — check if admin is logged in
    private boolean isAdminLoggedIn(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        return session != null && session.getAttribute("loggedInAdmin") != null;
    }
}