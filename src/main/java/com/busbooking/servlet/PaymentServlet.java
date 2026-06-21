package com.busbooking.servlet;
import com.busbooking.dao.CouponDAO;
import com.busbooking.dao.BookingDAO;
import com.busbooking.dao.PassengerDAO;
import com.busbooking.dao.PaymentDAO;
import com.busbooking.model.Booking;
import com.busbooking.model.Passenger;
import com.busbooking.model.Payment;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.util.List;

@WebServlet("/PaymentServlet")
public class PaymentServlet extends HttpServlet {

    private PaymentDAO paymentDAO = new PaymentDAO();
    private BookingDAO bookingDAO = new BookingDAO();
    private PassengerDAO passengerDAO = new PassengerDAO();
    private CouponDAO couponDAO = new CouponDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        if (action == null) {
            response.sendRedirect(request.getContextPath() + "/HomeServlet");
            return;
        }

        switch (action) {
            case "processPayment":
                processPayment(request, response);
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
            case "showPayment":
                showPaymentPage(request, response);
                break;
            default:
                response.sendRedirect(request.getContextPath() + "/HomeServlet");
        }
    }

    // 1. Show payment page
    private void showPaymentPage(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!isUserLoggedIn(request)) {
            response.sendRedirect(request.getContextPath() + "/pages/login.jsp");
            return;
        }

        HttpSession session = request.getSession(false);
        Integer bookingId = (Integer) session.getAttribute("pendingBookingId");
        Double totalAmount = (Double) session.getAttribute("pendingTotalAmount");

        if (bookingId == null || totalAmount == null) {
            response.sendRedirect(request.getContextPath() + "/HomeServlet");
            return;
        }

        Booking booking = bookingDAO.getBookingById(bookingId);
        request.setAttribute("booking", booking);
        request.setAttribute("totalAmount", totalAmount);
        request.setAttribute("couponList", couponDAO.getAvailableCoupons(totalAmount));
        request.getRequestDispatcher("pages/payment.jsp")
               .forward(request, response);
    }

    // 2. Process dummy payment
    private void processPayment(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!isUserLoggedIn(request)) {
            response.sendRedirect(request.getContextPath() + "/pages/login.jsp");
            return;
        }

        HttpSession session = request.getSession(false);
        Integer bookingId = (Integer) session.getAttribute("pendingBookingId");
        Double totalAmount = (Double) session.getAttribute("pendingTotalAmount");

        if (bookingId == null || totalAmount == null) {
            response.sendRedirect(request.getContextPath() + "/HomeServlet");
            return;
        }

        String paymentMethod = request.getParameter("paymentMethod");
        String cardNumber = request.getParameter("cardNumber");

        // Get final amount after coupon discount
        String finalAmountStr = request.getParameter("finalAmount");
        double finalAmount = totalAmount;
        if (finalAmountStr != null && !finalAmountStr.isEmpty()) {
            try {
                finalAmount = Double.parseDouble(finalAmountStr);
            } catch (NumberFormatException e) {
                finalAmount = totalAmount;
            }
        }

        // Dummy payment validation
        boolean paymentSuccess = false;
        if (paymentMethod.equals("Credit Card") || paymentMethod.equals("Debit Card")) {
            if (cardNumber != null && cardNumber.replaceAll("\\s", "").length() == 16) {
                paymentSuccess = true;
            }
        } else {
            paymentSuccess = true;
        }

        if (paymentSuccess) {
            Payment payment = new Payment();
            payment.setBookingId(bookingId);
            payment.setAmount(finalAmount);
            payment.setPaymentMethod(paymentMethod);
            payment.setStatus("SUCCESS");
            paymentDAO.addPayment(payment);

            // Increment coupon usage if applied
            String couponCode = request.getParameter("couponCode");
            if (couponCode != null && !couponCode.isEmpty()) {
                CouponDAO couponDAO = new CouponDAO();
                com.busbooking.model.Coupon coupon =
                    couponDAO.validateCoupon(couponCode, totalAmount);
                if (coupon != null) {
                    couponDAO.incrementUsage(coupon.getCouponId());
                }
            }

            session.removeAttribute("pendingBookingId");
            session.removeAttribute("pendingTotalAmount");
            session.removeAttribute("appliedCoupon");
            session.removeAttribute("couponDiscount");

            Booking booking = bookingDAO.getBookingById(bookingId);
            List<Passenger> passengers =
                passengerDAO.getPassengersByBookingId(bookingId);
            Payment savedPayment = paymentDAO.getPaymentByBookingId(bookingId);

            request.setAttribute("booking", booking);
            request.setAttribute("passengerList", passengers);
            request.setAttribute("payment", savedPayment);
            request.setAttribute("successMessage",
                "Payment successful! Your booking is confirmed.");
            request.getRequestDispatcher("/pages/bookingConfirmation.jsp")
                   .forward(request, response);
        } else {
            request.setAttribute("errorMessage",
                "Payment failed! Please check your card details.");
            request.setAttribute("totalAmount", totalAmount);
            Booking booking = bookingDAO.getBookingById(bookingId);
            request.setAttribute("booking", booking);
            request.setAttribute("couponList", couponDAO.getAvailableCoupons(totalAmount));
            request.getRequestDispatcher("/pages/payment.jsp")
                   .forward(request, response);
        }
    }

    // Helper method — check if user is logged in
    private boolean isUserLoggedIn(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        return session != null && session.getAttribute("loggedInUser") != null;
    }
}