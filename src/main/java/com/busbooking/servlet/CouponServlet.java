package com.busbooking.servlet;

import com.busbooking.dao.CouponDAO;
import com.busbooking.model.Coupon;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.io.PrintWriter;

@WebServlet("/CouponServlet")
public class CouponServlet extends HttpServlet {

    private CouponDAO couponDAO = new CouponDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        if (action == null) {
            response.sendRedirect(request.getContextPath() + "/CouponServlet?action=list");
            return;
        }

        if ("validate".equals(action)) {
            validateCoupon(request, response);
        } else if ("add".equals(action)) {
            addCoupon(request, response);
        } else if ("toggle".equals(action)) {
            toggleCoupon(request, response);
        } else {
            response.sendRedirect(request.getContextPath() + "/CouponServlet?action=list");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");
        if ("list".equals(action)) {
            listCoupons(request, response);
        }
    }

    private void validateCoupon(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        response.setContentType("application/json");
        PrintWriter out = response.getWriter();

        String code = request.getParameter("code");
        double amount = Double.parseDouble(request.getParameter("amount"));

        Coupon coupon = couponDAO.validateCoupon(code, amount);

        if (coupon != null) {
            double discount = Math.min(
                amount * coupon.getDiscountPercent() / 100,
                coupon.getMaxDiscount());
            double finalAmount = amount - discount;

            // Store coupon in session
            HttpSession session = request.getSession();
            session.setAttribute("appliedCoupon", coupon);
            session.setAttribute("couponDiscount", discount);

            out.println("{\"valid\": true, " +
                "\"discount\": " + String.format("%.2f", discount) + ", " +
                "\"finalAmount\": " + String.format("%.2f", finalAmount) + ", " +
                "\"message\": \"Coupon applied! You save Rs." +
                String.format("%.2f", discount) + "\"}");
        } else {
            out.println("{\"valid\": false, " +
                "\"message\": \"Invalid or expired coupon code\"}");
        }
    }

    private void addCoupon(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        try {
            Coupon coupon = new Coupon();
            String couponCode = request.getParameter("couponCode");
            if (couponCode == null || couponCode.trim().isEmpty()) {
                request.setAttribute("errorMessage", "Coupon code is required.");
                listCoupons(request, response);
                return;
            }

            coupon.setCouponCode(couponCode.trim().toUpperCase());
            coupon.setDiscountPercent(
                Integer.parseInt(request.getParameter("discountPercent")));
            coupon.setMaxDiscount(
                Double.parseDouble(request.getParameter("maxDiscount")));
            coupon.setMinBookingAmount(
                Double.parseDouble(request.getParameter("minBookingAmount")));
            coupon.setValidFrom(
                java.sql.Date.valueOf(request.getParameter("validFrom")));
            coupon.setValidTo(
                java.sql.Date.valueOf(request.getParameter("validTo")));
            coupon.setUsageLimit(
                Integer.parseInt(request.getParameter("usageLimit")));

            if (coupon.getValidTo().before(coupon.getValidFrom())) {
                request.setAttribute("errorMessage", "Valid To date cannot be before Valid From date.");
                listCoupons(request, response);
                return;
            }

            boolean added = couponDAO.addCoupon(coupon);
            if (added) {
                request.setAttribute("successMessage", "Coupon added successfully!");
                listCoupons(request, response);
            } else {
                request.setAttribute("errorMessage", "Unable to add coupon. Please check values and try again.");
                listCoupons(request, response);
            }
        } catch (Exception e) {
            request.setAttribute("errorMessage", "Invalid coupon data. Please fill all fields correctly.");
            listCoupons(request, response);
        }
    }

    private void toggleCoupon(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        int couponId = Integer.parseInt(request.getParameter("couponId"));
        couponDAO.toggleCouponStatus(couponId);
        response.sendRedirect(request.getContextPath() + "/CouponServlet?action=list");
    }

    private void listCoupons(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.setAttribute("couponList", couponDAO.getAllCoupons());
        request.getRequestDispatcher("/pages/admin/manageCoupons.jsp")
               .forward(request, response);
    }
}