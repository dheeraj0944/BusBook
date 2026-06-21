package com.busbooking.servlet;

import com.busbooking.dao.BookingDAO;
import com.busbooking.dao.PassengerDAO;
import com.busbooking.dao.ScheduleDAO;
import com.busbooking.model.Booking;
import com.busbooking.model.Passenger;
import com.busbooking.model.Schedule;
import com.busbooking.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

@WebServlet("/BookingServlet")
public class BookingServlet extends HttpServlet {

    private static final int MAX_SEATS_PER_BOOKING = 6;
    private BookingDAO bookingDAO = new BookingDAO();
    private PassengerDAO passengerDAO = new PassengerDAO();
    private ScheduleDAO scheduleDAO = new ScheduleDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        if (action == null) {
            response.sendRedirect(request.getContextPath() + "/HomeServlet");
            return;
        }

        switch (action) {
            case "selectSeats":
                showSeatSelection(request, response);
                break;
            case "passengerDetails":
                showPassengerDetails(request, response);
                break;
            case "confirmBooking":
                confirmBooking(request, response);
                break;
            default:
                response.sendRedirect(request.getContextPath() + "/HomeServlet");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if (action == null) {
            response.sendRedirect(request.getContextPath() + "/HomeServlet");
            return;
        }

        switch (action) {
            case "selectSeats":
                showSeatSelection(request, response);
                break;
            case "myBookings":
                showMyBookings(request, response);
                break;
            case "bookingDetails":
                showBookingDetails(request, response);
                break;
            default:
                response.sendRedirect(request.getContextPath() + "/HomeServlet");
        }
    }

    // 1. Show seat selection page
    private void showSeatSelection(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!isUserLoggedIn(request)) {
            response.sendRedirect(request.getContextPath() + "/pages/login.jsp");
            return;
        }

        int scheduleId = Integer.parseInt(request.getParameter("scheduleId"));
        Schedule schedule = scheduleDAO.getScheduleById(scheduleId);

        if (schedule == null) {
            response.sendRedirect(request.getContextPath() + "/HomeServlet");
            return;
        }

        List<String> bookedSeats = passengerDAO.getBookedSeatsByScheduleId(scheduleId);

        request.setAttribute("schedule", schedule);
        request.setAttribute("bookedSeats", bookedSeats);
        request.setAttribute("maxSeatsPerBooking", MAX_SEATS_PER_BOOKING);
        request.getRequestDispatcher("/pages/seatSelection.jsp")
               .forward(request, response);
    }

    // 2. Show passenger details page
    private void showPassengerDetails(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!isUserLoggedIn(request)) {
            response.sendRedirect(request.getContextPath() + "/pages/login.jsp");
            return;
        }

        int scheduleId = Integer.parseInt(request.getParameter("scheduleId"));
        String[] selectedSeats = request.getParameterValues("selectedSeats");

        if (selectedSeats == null || selectedSeats.length == 0) {
            request.setAttribute("errorMessage", "Please select at least one seat!");
            Schedule schedule = scheduleDAO.getScheduleById(scheduleId);
            List<String> bookedSeats = passengerDAO.getBookedSeatsByScheduleId(scheduleId);
            request.setAttribute("schedule", schedule);
            request.setAttribute("bookedSeats", bookedSeats);
            request.setAttribute("maxSeatsPerBooking", MAX_SEATS_PER_BOOKING);
            request.getRequestDispatcher("/pages/seatSelection.jsp")
                   .forward(request, response);
            return;
        }

        if (selectedSeats.length > MAX_SEATS_PER_BOOKING) {
            request.setAttribute("errorMessage", "You can book a maximum of " + MAX_SEATS_PER_BOOKING + " seats at once.");
            Schedule schedule = scheduleDAO.getScheduleById(scheduleId);
            List<String> bookedSeats = passengerDAO.getBookedSeatsByScheduleId(scheduleId);
            request.setAttribute("schedule", schedule);
            request.setAttribute("bookedSeats", bookedSeats);
            request.setAttribute("maxSeatsPerBooking", MAX_SEATS_PER_BOOKING);
            request.getRequestDispatcher("/pages/seatSelection.jsp")
                   .forward(request, response);
            return;
        }

        Schedule schedule = scheduleDAO.getScheduleById(scheduleId);
        double totalAmount = schedule.getFare() * selectedSeats.length;

        request.setAttribute("schedule", schedule);
        request.setAttribute("selectedSeats", selectedSeats);
        request.setAttribute("totalAmount", totalAmount);
        request.getRequestDispatcher("/pages/passengerDetails.jsp")
               .forward(request, response);
    }

    // 3. Confirm booking
    private void confirmBooking(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!isUserLoggedIn(request)) {
            response.sendRedirect(request.getContextPath() + "/pages/login.jsp");
            return;
        }

        HttpSession session = request.getSession(false);
        User loggedInUser = (User) session.getAttribute("loggedInUser");

        int scheduleId = Integer.parseInt(request.getParameter("scheduleId"));
        String[] selectedSeats = request.getParameterValues("selectedSeats");
        double totalAmount = Double.parseDouble(request.getParameter("totalAmount"));

        if (selectedSeats == null || selectedSeats.length == 0 || selectedSeats.length > MAX_SEATS_PER_BOOKING) {
            request.setAttribute("errorMessage", "Invalid seat selection. You can book up to " + MAX_SEATS_PER_BOOKING + " seats.");
            Schedule schedule = scheduleDAO.getScheduleById(scheduleId);
            List<String> bookedSeats = passengerDAO.getBookedSeatsByScheduleId(scheduleId);
            request.setAttribute("schedule", schedule);
            request.setAttribute("bookedSeats", bookedSeats);
            request.setAttribute("maxSeatsPerBooking", MAX_SEATS_PER_BOOKING);
            request.getRequestDispatcher("/pages/seatSelection.jsp")
                   .forward(request, response);
            return;
        }

        Booking booking = new Booking();
        booking.setUserId(loggedInUser.getUserId());
        booking.setScheduleId(scheduleId);
        booking.setTotalPassengers(selectedSeats.length);
        booking.setTotalAmount(totalAmount);

        int bookingId = bookingDAO.createBooking(booking);

        if (bookingId == -1) {
            request.setAttribute("errorMessage", "Booking failed! Please try again.");
            response.sendRedirect(request.getContextPath() + "/HomeServlet");
            return;
        }

        List<Passenger> passengers = new ArrayList<>();
        for (int i = 0; i < selectedSeats.length; i++) {
            Passenger passenger = new Passenger();
            passenger.setBookingId(bookingId);
            passenger.setName(request.getParameter("passengerName_" + i));
            passenger.setAge(Integer.parseInt(request.getParameter("passengerAge_" + i)));
            passenger.setGender(request.getParameter("passengerGender_" + i));
            passenger.setSeatNumber(selectedSeats[i]);
            passengers.add(passenger);
        }

        passengerDAO.addPassengers(passengers);
        scheduleDAO.updateAvailableSeats(scheduleId, selectedSeats.length);

        session.setAttribute("pendingBookingId", bookingId);
        session.setAttribute("pendingTotalAmount", totalAmount);

        response.sendRedirect(request.getContextPath() + "/PaymentServlet?action=showPayment");
    }

    // 4. Show my bookings page
    private void showMyBookings(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!isUserLoggedIn(request)) {
            response.sendRedirect(request.getContextPath() + "/pages/login.jsp");
            return;
        }

        HttpSession session = request.getSession(false);
        User loggedInUser = (User) session.getAttribute("loggedInUser");

        List<Booking> bookings = bookingDAO.getBookingsByUserId(loggedInUser.getUserId());
        request.setAttribute("bookingList", bookings);
        request.getRequestDispatcher("/pages/myBookings.jsp")
               .forward(request, response);
    }

    // 5. Show booking details page
    private void showBookingDetails(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!isUserLoggedIn(request)) {
            response.sendRedirect(request.getContextPath() + "/pages/login.jsp");
            return;
        }

        int bookingId = Integer.parseInt(request.getParameter("bookingId"));
        Booking booking = bookingDAO.getBookingById(bookingId);
        List<Passenger> passengers = passengerDAO.getPassengersByBookingId(bookingId);

        request.setAttribute("booking", booking);
        request.setAttribute("passengerList", passengers);
        request.getRequestDispatcher("/pages/bookingConfirmation.jsp")
               .forward(request, response);
    }

    // Helper method
    private boolean isUserLoggedIn(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        return session != null && session.getAttribute("loggedInUser") != null;
    }
}