package com.busbooking.servlet;

import com.busbooking.dao.BookingDAO;
import com.busbooking.dao.CancellationDAO;
import com.busbooking.dao.PassengerDAO;
import com.busbooking.dao.PaymentDAO;
import com.busbooking.dao.ScheduleDAO;
import com.busbooking.model.Booking;
import com.busbooking.model.Cancellation;
import com.busbooking.model.Passenger;
import com.busbooking.model.Payment;
import com.busbooking.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

@WebServlet("/CancellationServlet")
public class CancellationServlet extends HttpServlet {

    private CancellationDAO cancellationDAO = new CancellationDAO();
    private BookingDAO bookingDAO = new BookingDAO();
    private PaymentDAO paymentDAO = new PaymentDAO();
    private ScheduleDAO scheduleDAO = new ScheduleDAO();
    private PassengerDAO passengerDAO = new PassengerDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        switch (action) {
            case "cancelBooking":
                cancelBooking(request, response);
                break;
            default:
                response.sendRedirect("BookingServlet?action=myBookings");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if (action == null) {
            response.sendRedirect("BookingServlet?action=myBookings");
            return;
        }

        switch (action) {
            case "showCancel":
                showCancelPage(request, response);
                break;
            default:
                response.sendRedirect("BookingServlet?action=myBookings");
        }
    }

    // 1. Show cancel booking page
    private void showCancelPage(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!isUserLoggedIn(request)) {
            response.sendRedirect("pages/login.jsp");
            return;
        }

        int bookingId = Integer.parseInt(request.getParameter("bookingId"));
        Booking booking = bookingDAO.getBookingById(bookingId);

        // Security check — make sure booking belongs to logged in user
        HttpSession session = request.getSession(false);
        User loggedInUser = (User) session.getAttribute("loggedInUser");

        if (booking == null || booking.getUserId() != loggedInUser.getUserId()) {
            response.sendRedirect("BookingServlet?action=myBookings");
            return;
        }

        // Check if already cancelled
        if (booking.getStatus().equals("CANCELLED")) {
            request.setAttribute("errorMessage", "This booking is already cancelled!");
            request.setAttribute("bookingList",
                    bookingDAO.getBookingsByUserId(loggedInUser.getUserId()));
            request.getRequestDispatcher("pages/myBookings.jsp")
                   .forward(request, response);
            return;
        }

        List<Passenger> passengers = passengerDAO.getPassengersByBookingId(bookingId);
        Payment payment = paymentDAO.getPaymentByBookingId(bookingId);

        // Calculate refund amount (90% refund policy)
        double refundAmount = booking.getTotalAmount() * 0.90;

        request.setAttribute("booking", booking);
        request.setAttribute("passengerList", passengers);
        request.setAttribute("payment", payment);
        request.setAttribute("refundAmount", refundAmount);
        request.getRequestDispatcher("pages/cancelBooking.jsp")
               .forward(request, response);
    }

    // 2. Process cancellation
    private void cancelBooking(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!isUserLoggedIn(request)) {
            response.sendRedirect("pages/login.jsp");
            return;
        }

        HttpSession session = request.getSession(false);
        User loggedInUser = (User) session.getAttribute("loggedInUser");

        int bookingId = Integer.parseInt(request.getParameter("bookingId"));
        String reason = request.getParameter("reason");

        Booking booking = bookingDAO.getBookingById(bookingId);

        // Security check — make sure booking belongs to logged in user
        if (booking == null || booking.getUserId() != loggedInUser.getUserId()) {
            response.sendRedirect("BookingServlet?action=myBookings");
            return;
        }

        // Check if already cancelled
        if (booking.getStatus().equals("CANCELLED")) {
            request.setAttribute("errorMessage", "This booking is already cancelled!");
            request.setAttribute("bookingList",
                    bookingDAO.getBookingsByUserId(loggedInUser.getUserId()));
            request.getRequestDispatcher("pages/myBookings.jsp")
                   .forward(request, response);
            return;
        }

        // Calculate refund amount (90% refund policy)
        double refundAmount = booking.getTotalAmount() * 0.90;

        // Step 1 — Update booking status to CANCELLED
        boolean bookingCancelled = bookingDAO.cancelBooking(bookingId);

        // Step 2 — Update payment status to REFUNDED
        boolean paymentRefunded = paymentDAO.updatePaymentStatusToRefunded(bookingId);

        // Step 3 — Restore available seats in schedule
        boolean seatsRestored = scheduleDAO.restoreAvailableSeats(
                booking.getScheduleId(), booking.getTotalPassengers());

        // Step 4 — Save cancellation record
        Cancellation cancellation = new Cancellation();
        cancellation.setBookingId(bookingId);
        cancellation.setRefundAmount(refundAmount);
        cancellation.setReason(reason);

        boolean cancellationSaved = cancellationDAO.addCancellation(cancellation);

        if (bookingCancelled && paymentRefunded && seatsRestored && cancellationSaved) {
            // Fetch updated data for confirmation
            Booking cancelledBooking = bookingDAO.getBookingById(bookingId);
            Cancellation savedCancellation = cancellationDAO.getCancellationByBookingId(bookingId);
            List<Passenger> passengers = passengerDAO.getPassengersByBookingId(bookingId);

            request.setAttribute("booking", cancelledBooking);
            request.setAttribute("cancellation", savedCancellation);
            request.setAttribute("passengerList", passengers);
            request.setAttribute("successMessage",
                    "Booking cancelled successfully! Refund of Rs." +
                    String.format("%.2f", refundAmount) + " will be processed shortly.");

            request.getRequestDispatcher("pages/cancelBooking.jsp")
                   .forward(request, response);
        } else {
            request.setAttribute("errorMessage", "Cancellation failed! Please try again.");
            request.setAttribute("bookingList",
                    bookingDAO.getBookingsByUserId(loggedInUser.getUserId()));
            request.getRequestDispatcher("pages/myBookings.jsp")
                   .forward(request, response);
        }
    }

    // Helper method — check if user is logged in
    private boolean isUserLoggedIn(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        return session != null && session.getAttribute("loggedInUser") != null;
    }
}