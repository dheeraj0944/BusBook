package com.busbooking.servlet;

import com.busbooking.dao.ReviewDAO;
import com.busbooking.model.Review;
import com.busbooking.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/ReviewServlet")
public class ReviewServlet extends HttpServlet {

    private ReviewDAO reviewDAO = new ReviewDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("addReview".equals(action)) {
            addReview(request, response);
        } else {
            response.sendRedirect(request.getContextPath() + "/HomeServlet");
        }
    }

    private void addReview(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("loggedInUser") == null) {
            response.sendRedirect(request.getContextPath() + "/pages/login.jsp");
            return;
        }

        User user = (User) session.getAttribute("loggedInUser");

        int busId = Integer.parseInt(request.getParameter("busId"));
        int bookingId = Integer.parseInt(request.getParameter("bookingId"));
        int rating = Integer.parseInt(request.getParameter("rating"));
        String reviewText = request.getParameter("reviewText");

        if (reviewDAO.hasUserReviewed(user.getUserId(), bookingId)) {
            response.sendRedirect(request.getContextPath() +
                "/BookingServlet?action=myBookings&error=already_reviewed");
            return;
        }

        Review review = new Review();
        review.setBusId(busId);
        review.setUserId(user.getUserId());
        review.setBookingId(bookingId);
        review.setRating(rating);
        review.setReviewText(reviewText);

        reviewDAO.addReview(review);
        response.sendRedirect(request.getContextPath() +
            "/BookingServlet?action=myBookings&success=review_added");
    }
}