<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Booking Confirmation — BusBook</title>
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

        /* ── Progress Bar ── */
        .progress-bar {
            background: white;
            padding: 20px 40px;
            display: flex;
            justify-content: center;
            box-shadow: 0 2px 8px rgba(0,0,0,0.06);
        }

        .step {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 14px;
            font-weight: 600;
            color: #bbb;
        }

        .step.done { color: #2e7d32; }

        .step-number {
            width: 28px;
            height: 28px;
            border-radius: 50%;
            background: #e0e0e0;
            color: #888;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 13px;
            font-weight: 700;
        }

        .step.done .step-number {
            background: #2e7d32;
            color: white;
        }

        .step-divider {
            width: 60px;
            height: 2px;
            background: #e0e0e0;
            margin: 0 8px;
            align-self: center;
        }

        .step-divider.done { background: #2e7d32; }

        /* ── Main Container ── */
        .container {
            max-width: 800px;
            margin: 30px auto;
            padding: 0 20px;
            flex: 1;
            width: 100%;
        }

        /* ── Success Banner ── */
        .success-banner {
            background: linear-gradient(135deg, #2e7d32, #43a047);
            border-radius: 16px;
            padding: 32px;
            text-align: center;
            color: white;
            margin-bottom: 24px;
            box-shadow: 0 4px 20px rgba(46,125,50,0.3);
        }

        .success-banner .check-icon {
            font-size: 60px;
            margin-bottom: 12px;
        }

        .success-banner h2 {
            font-size: 28px;
            margin-bottom: 8px;
        }

        .success-banner p {
            font-size: 16px;
            opacity: 0.9;
        }

        .booking-id {
            background: rgba(255,255,255,0.2);
            border-radius: 8px;
            padding: 10px 20px;
            display: inline-block;
            margin-top: 16px;
            font-size: 18px;
            font-weight: 700;
            letter-spacing: 1px;
        }

        /* ── Ticket Card ── */
        .ticket-card {
            background: white;
            border-radius: 16px;
            box-shadow: 0 4px 20px rgba(0,0,0,0.10);
            overflow: hidden;
            margin-bottom: 24px;
        }

        .ticket-header {
            background: linear-gradient(135deg, #1a73e8, #0d47a1);
            padding: 20px 28px;
            color: white;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .ticket-header h3 {
            font-size: 20px;
        }

        .ticket-header .bus-badge {
            background: rgba(255,255,255,0.2);
            padding: 6px 16px;
            border-radius: 20px;
            font-size: 14px;
            font-weight: 600;
        }

        .ticket-body {
            padding: 28px;
        }

        /* Route display */
        .route-display {
            display: flex;
            align-items: center;
            justify-content: space-between;
            margin-bottom: 28px;
            padding-bottom: 20px;
            border-bottom: 2px dashed #e0e0e0;
        }

        .route-point .city {
            font-size: 26px;
            font-weight: 700;
            color: #1a1a1a;
        }

        .route-point .time {
            font-size: 18px;
            color: #1a73e8;
            font-weight: 600;
            margin-top: 4px;
        }

        .route-point .label {
            font-size: 12px;
            color: #888;
            margin-top: 2px;
        }

        .route-arrow {
            text-align: center;
            flex: 1;
            padding: 0 20px;
        }

        .route-arrow .arrow {
            font-size: 28px;
            color: #1a73e8;
        }

        .route-arrow .bus-type {
            font-size: 13px;
            color: #888;
            margin-top: 4px;
        }

        /* Details Grid */
        .details-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
            margin-bottom: 24px;
        }

        .detail-item .d-label {
            font-size: 12px;
            color: #888;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .detail-item .d-value {
            font-size: 15px;
            font-weight: 600;
            color: #1a1a1a;
            margin-top: 4px;
        }

        /* Passengers Table */
        .passengers-section h4 {
            font-size: 16px;
            font-weight: 700;
            color: #1a1a1a;
            margin-bottom: 14px;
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
            padding: 12px 14px;
            font-size: 14px;
            color: #333;
            border-bottom: 1px solid #f0f2f5;
        }

        tr:last-child td { border-bottom: none; }

        /* Payment Summary */
        .payment-summary {
            background: #f0f7ff;
            border-radius: 10px;
            padding: 20px;
            margin-top: 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .payment-summary .p-method {
            font-size: 14px;
            color: #555;
        }

        .payment-summary .p-amount {
            font-size: 24px;
            font-weight: 700;
            color: #1a73e8;
        }

        .payment-summary .p-status {
            background: #e8f5e9;
            color: #2e7d32;
            padding: 6px 16px;
            border-radius: 20px;
            font-size: 13px;
            font-weight: 600;
        }

        /* ── Action Buttons ── */
        .action-buttons {
            display: flex;
            gap: 16px;
            margin-bottom: 40px;
        }

        .btn-primary {
            flex: 1;
            background-color: #1a73e8;
            color: white;
            border: none;
            padding: 14px;
            border-radius: 8px;
            font-size: 15px;
            font-weight: 600;
            cursor: pointer;
            text-align: center;
            text-decoration: none;
            display: block;
            transition: background 0.2s;
        }

        .btn-primary:hover { background-color: #1557b0; }

        .btn-secondary {
            flex: 1;
            background-color: white;
            color: #1a73e8;
            border: 2px solid #1a73e8;
            padding: 14px;
            border-radius: 8px;
            font-size: 15px;
            font-weight: 600;
            cursor: pointer;
            text-align: center;
            text-decoration: none;
            display: block;
            transition: all 0.2s;
        }

        .btn-secondary:hover {
            background-color: #e8f0fe;
        }

        /* ── Footer ── */
        .footer {
            background-color: #1a1a2e;
            color: #aaa;
            text-align: center;
            padding: 20px;
            font-size: 14px;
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

<!-- Progress Bar -->
<div class="progress-bar">
    <div class="step done">
        <div class="step-number">✓</div>
        Select Seats
    </div>
    <div class="step-divider done"></div>
    <div class="step done">
        <div class="step-number">✓</div>
        Passenger Details
    </div>
    <div class="step-divider done"></div>
    <div class="step done">
        <div class="step-number">✓</div>
        Payment
    </div>
    <div class="step-divider done"></div>
    <div class="step done">
        <div class="step-number">✓</div>
        Confirmation
    </div>
</div>

<div class="container">

    <!-- Success Banner -->
    <div class="success-banner">
        <div class="check-icon">✅</div>
        <h2>Booking Confirmed!</h2>
        <p>Your bus ticket has been booked successfully</p>
        <div class="booking-id">
            Booking ID: #${booking.bookingId}
        </div>
    </div>

    <!-- Ticket Card -->
    <div class="ticket-card">

        <!-- Ticket Header -->
        <div class="ticket-header">
            <h3>🎟️ Your Ticket</h3>
            <span class="bus-badge">${booking.busName} • ${booking.busNumber}</span>
        </div>

        <div class="ticket-body">

            <!-- Route Display -->
            <div class="route-display">
                <div class="route-point">
                    <div class="city">${booking.source}</div>
                    <div class="time">${booking.departureTime}</div>
                    <div class="label">Departure</div>
                </div>

                <div class="route-arrow">
                    <div class="arrow">🚌 ──────→</div>
                    <div class="bus-type">${booking.busType}</div>
                </div>

                <div class="route-point" style="text-align:right;">
                    <div class="city">${booking.destination}</div>
                    <div class="time">${booking.arrivalTime}</div>
                    <div class="label">Arrival</div>
                </div>
            </div>

            <!-- Details Grid -->
            <div class="details-grid">
                <div class="detail-item">
                    <div class="d-label">Travel Date</div>
                    <div class="d-value">${booking.travelDate}</div>
                </div>
                <div class="detail-item">
                    <div class="d-label">Total Passengers</div>
                    <div class="d-value">${booking.totalPassengers}</div>
                </div>
                <div class="detail-item">
                    <div class="d-label">Booking Date</div>
                    <div class="d-value">${booking.bookingDate}</div>
                </div>
                <div class="detail-item">
                    <div class="d-label">Passenger Name</div>
                    <div class="d-value">${booking.userFullName}</div>
                </div>
                <div class="detail-item">
                    <div class="d-label">Contact</div>
                    <div class="d-value">${booking.userPhone}</div>
                </div>
                <div class="detail-item">
                    <div class="d-label">Status</div>
                    <div class="d-value" style="color:#2e7d32;">
                        ✅ ${booking.status}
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
                            <th>Seat No.</th>
                        </tr>
                    </thead>
                    <tbody>
                        <c:forEach var="passenger" items="${passengerList}"
                                   varStatus="status">
                            <tr>
                                <td>${status.index + 1}</td>
                                <td>${passenger.name}</td>
                                <td>${passenger.age}</td>
                                <td>${passenger.gender}</td>
                                <td><strong>${passenger.seatNumber}</strong></td>
                            </tr>
                        </c:forEach>
                    </tbody>
                </table>
            </div>

            <!-- Payment Summary -->
            <div class="payment-summary">
                <div>
                    <div class="p-method">
                        Payment via ${payment.paymentMethod}
                    </div>
                    <div style="font-size:12px;color:#888;margin-top:4px;">
                        ${payment.paymentDate}
                    </div>
                </div>
                <div class="p-amount">₹${payment.amount}</div>
                <div class="p-status">✅ ${payment.status}</div>
            </div>

        </div>
    </div>

    <!-- Action Buttons -->
    <!-- Action Buttons -->
<div class="action-buttons">
    <a href="${pageContext.request.contextPath}/PDFTicketServlet?bookingId=${booking.bookingId}"
       class="btn-primary" style="background:linear-gradient(135deg,#15803d,#16a34a);">
        <i class="fas fa-download"></i> Download Ticket PDF
    </a>
    <a href="${pageContext.request.contextPath}/BookingServlet?action=myBookings"
       class="btn-primary">
        <i class="fas fa-ticket-alt"></i> View My Bookings
    </a>
    <a href="${pageContext.request.contextPath}/HomeServlet"
       class="btn-secondary">
        <i class="fas fa-home"></i> Back to Home
    </a>
</div>

<!-- Review Section -->
<div style="background:white;border-radius:16px;padding:28px;
            box-shadow:0 4px 20px rgba(108,99,255,0.1);margin-bottom:40px;">
    <h3 style="font-size:18px;color:#1a1a2e;margin-bottom:20px;">
        ⭐ Rate Your Experience
    </h3>
    <form action="${pageContext.request.contextPath}/ReviewServlet" method="post">
        <input type="hidden" name="action" value="addReview"/>
        <input type="hidden" name="busId" value="${booking.scheduleId}"/>
        <input type="hidden" name="bookingId" value="${booking.bookingId}"/>

        <div style="margin-bottom:16px;">
            <label style="font-size:13px;font-weight:700;color:#718096;
                          display:block;margin-bottom:8px;">
                YOUR RATING
            </label>
            <div style="display:flex;gap:8px;" id="starRating">
                <c:forEach begin="1" end="5" var="i">
                    <span onclick="setRating(${i})"
                          style="font-size:32px;cursor:pointer;
                                 transition:transform 0.2s;"
                          class="star" data-value="${i}">☆</span>
                </c:forEach>
            </div>
            <input type="hidden" name="rating" id="ratingInput" value="5"/>
        </div>

        <div style="margin-bottom:16px;">
            <label style="font-size:13px;font-weight:700;color:#718096;
                          display:block;margin-bottom:8px;">
                YOUR REVIEW
            </label>
            <textarea name="reviewText"
                      style="width:100%;padding:12px 16px;
                             border:2px solid #e2e8f0;border-radius:10px;
                             font-size:14px;resize:vertical;min-height:100px;
                             outline:none;font-family:inherit;"
                      placeholder="Share your experience with this bus..."></textarea>
        </div>

        <button type="submit"
                style="background:linear-gradient(135deg,#6c63ff,#5a52d5);
                       color:white;border:none;padding:12px 28px;
                       border-radius:10px;font-size:15px;font-weight:700;
                       cursor:pointer;">
            <i class="fas fa-star"></i> Submit Review
        </button>
    </form>
</div>

</div>
<script>
function setRating(value) {
    document.getElementById('ratingInput').value = value;
    const stars = document.querySelectorAll('.star');
    stars.forEach((star, index) => {
        star.textContent = index < value ? '★' : '☆';
        star.style.color = index < value ? '#f59e0b' : '#ccc';
        star.style.transform = index < value ? 'scale(1.1)' : 'scale(1)';
    });
}
setRating(5);
</script>
<!-- Footer -->
<div class="footer">
    <p>&copy; 2024 <span>BusBook</span>. All rights reserved.</p>
</div>

</body>
</html>