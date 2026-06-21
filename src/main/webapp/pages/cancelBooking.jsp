<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Cancel Booking — BusBook</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        body {
            background-color: #f0f2f5;
            min-height: 100vh;
            display: flex;
            flex-direction: column;
        }

        /* ── Navbar ── */
        .navbar {
            background-color: #1a73e8;
            padding: 15px 40px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            box-shadow: 0 2px 8px rgba(0,0,0,0.2);
        }

        .navbar .logo {
            color: white;
            font-size: 26px;
            font-weight: 700;
            text-decoration: none;
        }

        .navbar .logo span { color: #ffd600; }

        .nav-links a {
            color: white;
            text-decoration: none;
            margin-left: 20px;
            font-size: 15px;
            font-weight: 500;
        }

        .nav-links a:hover { color: #ffd600; }

        .nav-links .btn-logout {
            background-color: #ffd600;
            color: #1a1a1a;
            padding: 8px 18px;
            border-radius: 20px;
            font-weight: 600;
        }

        /* ── Main Container ── */
        .container {
            max-width: 700px;
            margin: 30px auto;
            padding: 0 20px;
            flex: 1;
            width: 100%;
        }

        .page-header {
            margin-bottom: 24px;
        }

        .page-header h2 {
            font-size: 26px;
            color: #1a1a1a;
            font-weight: 700;
        }

        .page-header p {
            font-size: 15px;
            color: #777;
            margin-top: 4px;
        }

        /* ── Alert ── */
        .alert {
            padding: 14px 18px;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 500;
            margin-bottom: 20px;
        }

        .alert-success {
            background-color: #e8f5e9;
            color: #2e7d32;
            border-left: 4px solid #2e7d32;
        }

        .alert-error {
            background-color: #ffebee;
            color: #c62828;
            border-left: 4px solid #c62828;
        }

        /* ── Booking Summary Card ── */
        .booking-summary-card {
            background: white;
            border-radius: 12px;
            box-shadow: 0 2px 12px rgba(0,0,0,0.08);
            overflow: hidden;
            margin-bottom: 20px;
        }

        .card-header {
            background: linear-gradient(135deg, #1a73e8, #0d47a1);
            padding: 16px 24px;
            color: white;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .card-header h3 {
            font-size: 17px;
            font-weight: 600;
        }

        .card-header .booking-id {
            font-size: 14px;
            opacity: 0.85;
        }

        .card-body {
            padding: 24px;
        }

        .route-display {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 20px;
            padding-bottom: 16px;
            border-bottom: 2px dashed #e0e0e0;
        }

        .route-point .city {
            font-size: 22px;
            font-weight: 700;
            color: #1a1a1a;
        }

        .route-point .time {
            font-size: 15px;
            color: #1a73e8;
            font-weight: 600;
            margin-top: 3px;
        }

        .route-arrow {
            text-align: center;
            flex: 1;
            padding: 0 16px;
            font-size: 22px;
            color: #1a73e8;
        }

        .details-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 16px;
            margin-bottom: 20px;
        }

        .detail-item .d-label {
            font-size: 12px;
            color: #888;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .detail-item .d-value {
            font-size: 14px;
            font-weight: 600;
            color: #1a1a1a;
            margin-top: 3px;
        }

        /* Passengers Table */
        .passengers-section {
            margin-top: 4px;
        }

        .passengers-section h4 {
            font-size: 15px;
            font-weight: 700;
            color: #1a1a1a;
            margin-bottom: 12px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
        }

        th {
            background: #f0f2f5;
            padding: 10px 14px;
            text-align: left;
            font-size: 13px;
            font-weight: 600;
            color: #555;
            text-transform: uppercase;
        }

        td {
            padding: 10px 14px;
            font-size: 14px;
            color: #333;
            border-bottom: 1px solid #f0f2f5;
        }

        tr:last-child td { border-bottom: none; }

        /* ── Refund Card ── */
        .refund-card {
            background: #fff8e1;
            border: 2px solid #ffd600;
            border-radius: 12px;
            padding: 20px 24px;
            margin-bottom: 20px;
        }

        .refund-card h3 {
            font-size: 16px;
            font-weight: 700;
            color: #f57f17;
            margin-bottom: 14px;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .refund-row {
            display: flex;
            justify-content: space-between;
            margin-bottom: 8px;
            font-size: 14px;
        }

        .refund-row .r-label { color: #777; }
        .refund-row .r-value { font-weight: 600; color: #1a1a1a; }

        .refund-total {
            display: flex;
            justify-content: space-between;
            padding-top: 12px;
            border-top: 2px solid #ffd600;
            margin-top: 8px;
        }

        .refund-total .rt-label {
            font-size: 16px;
            font-weight: 700;
            color: #1a1a1a;
        }

        .refund-total .rt-value {
            font-size: 22px;
            font-weight: 700;
            color: #2e7d32;
        }

        /* ── Cancel Form ── */
        .cancel-form-card {
            background: white;
            border-radius: 12px;
            padding: 24px;
            box-shadow: 0 2px 12px rgba(0,0,0,0.08);
            margin-bottom: 24px;
        }

        .cancel-form-card h3 {
            font-size: 18px;
            color: #c62828;
            margin-bottom: 20px;
            padding-bottom: 12px;
            border-bottom: 2px solid #ffebee;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            font-size: 13px;
            font-weight: 600;
            color: #555;
            margin-bottom: 6px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .form-group select,
        .form-group textarea {
            width: 100%;
            padding: 12px 16px;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            font-size: 15px;
            color: #333;
            outline: none;
            transition: border-color 0.2s;
            font-family: inherit;
        }

        .form-group select:focus,
        .form-group textarea:focus {
            border-color: #c62828;
        }

        .form-group textarea {
            resize: vertical;
            min-height: 100px;
        }

        /* Warning Box */
        .warning-box {
            background: #ffebee;
            border: 2px solid #ef9a9a;
            border-radius: 10px;
            padding: 16px;
            margin-bottom: 20px;
            font-size: 14px;
            color: #c62828;
            line-height: 1.6;
        }

        .warning-box strong { font-weight: 700; }

        /* Action Buttons */
        .action-buttons {
            display: flex;
            gap: 16px;
        }

        .btn-confirm-cancel {
            flex: 1;
            background-color: #c62828;
            color: white;
            border: none;
            padding: 14px;
            border-radius: 8px;
            font-size: 15px;
            font-weight: 600;
            cursor: pointer;
            transition: background 0.2s;
        }

        .btn-confirm-cancel:hover { background-color: #b71c1c; }

        .btn-go-back {
            flex: 1;
            background-color: white;
            color: #1a73e8;
            border: 2px solid #1a73e8;
            padding: 14px;
            border-radius: 8px;
            font-size: 15px;
            font-weight: 600;
            cursor: pointer;
            text-decoration: none;
            text-align: center;
            transition: all 0.2s;
        }

        .btn-go-back:hover { background-color: #e8f0fe; }

        /* ── Cancellation Confirmed Card ── */
        .cancelled-banner {
            background: linear-gradient(135deg, #c62828, #b71c1c);
            border-radius: 16px;
            padding: 28px;
            text-align: center;
            color: white;
            margin-bottom: 24px;
        }

        .cancelled-banner .icon { font-size: 50px; margin-bottom: 12px; }
        .cancelled-banner h2 { font-size: 26px; margin-bottom: 8px; }
        .cancelled-banner p { font-size: 15px; opacity: 0.9; }

        .refund-info-box {
            background: #e8f5e9;
            border: 2px solid #a5d6a7;
            border-radius: 10px;
            padding: 16px 20px;
            margin-bottom: 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .refund-info-box .ri-label {
            font-size: 14px;
            color: #555;
        }

        .refund-info-box .ri-amount {
            font-size: 22px;
            font-weight: 700;
            color: #2e7d32;
        }

        /* ── Footer ── */
        .footer {
            background-color: #1a1a2e;
            color: #aaa;
            text-align: center;
            padding: 20px;
            font-size: 14px;
            margin-top: 40px;
        }

        .footer span { color: #1a73e8; font-weight: 600; }
    </style>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/premium-dark.css"/>
    <script src="${pageContext.request.contextPath}/assets/js/theme-toggle.js" defer></script>
</head>
<body>

<!-- Navbar -->
<nav class="navbar">
    <a href="${pageContext.request.contextPath}/HomeServlet" class="logo">Bus<span>Book</span></a>
    <div class="nav-links">
        <a href="${pageContext.request.contextPath}/HomeServlet">Home</a>
        <a href="${pageContext.request.contextPath}/BookingServlet?action=myBookings">My Bookings</a>
        <a href="${pageContext.request.contextPath}/UserServlet?action=profile">Profile</a>
        <a href="${pageContext.request.contextPath}/UserServlet?action=logout" class="btn-logout">Logout</a>
    </div>
</nav>

<div class="container">

    <c:choose>

        <%-- If cancellation is successful show confirmation --%>
        <c:when test="${not empty successMessage}">

            <div class="cancelled-banner">
                <div class="icon">❌</div>
                <h2>Booking Cancelled</h2>
                <p>${successMessage}</p>
            </div>

            <!-- Refund Info -->
            <div class="refund-info-box">
                <div>
                    <div class="ri-label">Refund Amount</div>
                    <div style="font-size:12px;color:#888;margin-top:3px;">
                        Will be credited within 5-7 business days
                    </div>
                </div>
                <div class="ri-amount">
                    ₹${cancellation.refundAmount}
                </div>
            </div>

            <!-- Cancelled Booking Summary -->
            <div class="booking-summary-card">
                <div class="card-header">
                    <h3>🎟️ Cancelled Booking</h3>
                    <span class="booking-id">
                        Booking #${booking.bookingId}
                    </span>
                </div>
                <div class="card-body">
                    <div class="route-display">
                        <div class="route-point">
                            <div class="city">${booking.source}</div>
                            <div class="time">${booking.departureTime}</div>
                        </div>
                        <div class="route-arrow">🚌 ────→</div>
                        <div class="route-point" style="text-align:right;">
                            <div class="city">${booking.destination}</div>
                            <div class="time">${booking.arrivalTime}</div>
                        </div>
                    </div>

                    <div class="details-grid">
                        <div class="detail-item">
                            <div class="d-label">Travel Date</div>
                            <div class="d-value">${booking.travelDate}</div>
                        </div>
                        <div class="detail-item">
                            <div class="d-label">Passengers</div>
                            <div class="d-value">
                                ${booking.totalPassengers}
                            </div>
                        </div>
                        <div class="detail-item">
                            <div class="d-label">Cancelled On</div>
                            <div class="d-value">
                                ${cancellation.cancellationDate}
                            </div>
                        </div>
                    </div>

                    <!-- Passengers Table -->
                    <div class="passengers-section">
                        <h4>👥 Passenger Details</h4>
                        <table>
                            <thead>
                                <tr>
                                    <th>#</th>
                                    <th>Name</th>
                                    <th>Age</th>
                                    <th>Gender</th>
                                    <th>Seat</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="p" items="${passengerList}"
                                           varStatus="st">
                                    <tr>
                                        <td>${st.index + 1}</td>
                                        <td>${p.name}</td>
                                        <td>${p.age}</td>
                                        <td>${p.gender}</td>
                                        <td><strong>${p.seatNumber}</strong></td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>

            <!-- Action Buttons -->
            <div class="action-buttons">
                <a href="${pageContext.request.contextPath}/BookingServlet?action=myBookings"
                   class="btn-go-back">
                    📋 View My Bookings
                </a>
                <a href="${pageContext.request.contextPath}/HomeServlet" class="btn-go-back">
                    🏠 Back to Home
                </a>
            </div>

        </c:when>

        <%-- Show cancel confirmation form --%>
        <c:otherwise>

            <div class="page-header">
                <h2>❌ Cancel Booking</h2>
                <p>Please review your booking details before cancelling</p>
            </div>

            <!-- Error Message -->
            <c:if test="${not empty errorMessage}">
                <div class="alert alert-error">${errorMessage}</div>
            </c:if>

            <!-- Booking Summary -->
            <div class="booking-summary-card">
                <div class="card-header">
                    <h3>🎟️ Booking Details</h3>
                    <span class="booking-id">
                        Booking #${booking.bookingId}
                    </span>
                </div>
                <div class="card-body">
                    <div class="route-display">
                        <div class="route-point">
                            <div class="city">${booking.source}</div>
                            <div class="time">${booking.departureTime}</div>
                        </div>
                        <div class="route-arrow">🚌 ────→</div>
                        <div class="route-point" style="text-align:right;">
                            <div class="city">${booking.destination}</div>
                            <div class="time">${booking.arrivalTime}</div>
                        </div>
                    </div>

                    <div class="details-grid">
                        <div class="detail-item">
                            <div class="d-label">Travel Date</div>
                            <div class="d-value">${booking.travelDate}</div>
                        </div>
                        <div class="detail-item">
                            <div class="d-label">Bus</div>
                            <div class="d-value">${booking.busName}</div>
                        </div>
                        <div class="detail-item">
                            <div class="d-label">Passengers</div>
                            <div class="d-value">
                                ${booking.totalPassengers}
                            </div>
                        </div>
                    </div>

                    <!-- Passengers Table -->
                    <div class="passengers-section">
                        <h4>👥 Passenger Details</h4>
                        <table>
                            <thead>
                                <tr>
                                    <th>#</th>
                                    <th>Name</th>
                                    <th>Age</th>
                                    <th>Gender</th>
                                    <th>Seat</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="p" items="${passengerList}"
                                           varStatus="st">
                                    <tr>
                                        <td>${st.index + 1}</td>
                                        <td>${p.name}</td>
                                        <td>${p.age}</td>
                                        <td>${p.gender}</td>
                                        <td><strong>${p.seatNumber}</strong></td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </div>
            </div>

            <!-- Refund Policy Card -->
            <div class="refund-card">
                <h3>💰 Refund Details</h3>
                <div class="refund-row">
                    <span class="r-label">Total Paid</span>
                    <span class="r-value">₹${booking.totalAmount}</span>
                </div>
                <div class="refund-row">
                    <span class="r-label">Cancellation Charge (10%)</span>
                    <span class="r-value" style="color:#c62828;">
                        - ₹${booking.totalAmount * 0.10}
                    </span>
                </div>
                <div class="refund-total">
                    <span class="rt-label">Refund Amount</span>
                    <span class="rt-value">₹${refundAmount}</span>
                </div>
            </div>

            <!-- Warning Box -->
            <div class="warning-box">
                ⚠️ <strong>Warning:</strong> This action cannot be undone.
                Once cancelled, your seats will be released and the
                refund of <strong>₹${refundAmount}</strong> will be
                processed within 5-7 business days.
            </div>

            <!-- Cancel Form -->
            <div class="cancel-form-card">
                <h3>❌ Confirm Cancellation</h3>

                <form action="${pageContext.request.contextPath}/CancellationServlet" method="post">
                    <input type="hidden" name="action" value="cancelBooking"/>
                    <input type="hidden" name="bookingId"
                           value="${booking.bookingId}"/>

                    <div class="form-group">
                        <label>Reason for Cancellation</label>
                        <select name="reason" required>
                            <option value="">Select a reason</option>
                            <option value="Change of plans">
                                Change of plans
                            </option>
                            <option value="Emergency">Emergency</option>
                            <option value="Found better option">
                                Found better option
                            </option>
                            <option value="Travel date changed">
                                Travel date changed
                            </option>
                            <option value="Health issues">
                                Health issues
                            </option>
                            <option value="Other">Other</option>
                        </select>
                    </div>

                    <div class="action-buttons">
                        <button type="submit"
                                class="btn-confirm-cancel"
                                onclick="return confirm(
                                'Are you sure you want to cancel this booking?')">
                            ❌ Yes, Cancel Booking
                        </button>
                        <a href="${pageContext.request.contextPath}/BookingServlet?action=myBookings"
                           class="btn-go-back">
                            ← Keep My Booking
                        </a>
                    </div>
                </form>
            </div>

        </c:otherwise>
    </c:choose>

</div>

<!-- Footer -->
<div class="footer">
    <p>&copy; 2024 <span>BusBook</span>. All rights reserved.</p>
</div>

</body>
</html>