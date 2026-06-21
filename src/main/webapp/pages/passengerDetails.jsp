<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<%@ taglib uri="jakarta.tags.functions" prefix="fn" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Passenger Details — BusBook</title>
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

        .step.active { color: #1a73e8; }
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

        .step.active .step-number {
            background: #1a73e8;
            color: white;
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

        .container {
            max-width: 900px;
            margin: 30px auto;
            padding: 0 20px;
            flex: 1;
            width: 100%;
            display: grid;
            grid-template-columns: 1fr 300px;
            gap: 24px;
            align-items: start;
        }

        .passenger-card {
            background: white;
            border-radius: 12px;
            padding: 28px;
            box-shadow: 0 2px 12px rgba(0,0,0,0.08);
            margin-bottom: 20px;
        }

        .passenger-card h3 {
            font-size: 17px;
            font-weight: 700;
            color: #1a1a1a;
            margin-bottom: 20px;
            padding-bottom: 12px;
            border-bottom: 2px solid #f0f2f5;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .seat-badge {
            background: #1a73e8;
            color: white;
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 13px;
        }

        .form-row {
            display: grid;
            grid-template-columns: 2fr 1fr 1fr;
            gap: 16px;
        }

        .form-group {
            display: flex;
            flex-direction: column;
            gap: 6px;
        }

        .form-group label {
            font-size: 13px;
            font-weight: 600;
            color: #555;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .form-group input,
        .form-group select {
            padding: 11px 14px;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            font-size: 15px;
            color: #333;
            outline: none;
            transition: border-color 0.2s;
        }

        .form-group input:focus,
        .form-group select:focus {
            border-color: #1a73e8;
        }

        .summary-card {
            background: white;
            border-radius: 12px;
            padding: 24px;
            box-shadow: 0 2px 12px rgba(0,0,0,0.08);
            position: sticky;
            top: 20px;
        }

        .summary-card h3 {
            font-size: 18px;
            color: #1a73e8;
            margin-bottom: 20px;
            padding-bottom: 12px;
            border-bottom: 2px solid #f0f2f5;
        }

        .summary-row {
            display: flex;
            justify-content: space-between;
            margin-bottom: 12px;
            font-size: 14px;
        }

        .summary-row .s-label { color: #777; }
        .summary-row .s-value {
            font-weight: 600;
            color: #1a1a1a;
            text-align: right;
        }

        .total-row {
            display: flex;
            justify-content: space-between;
            padding-top: 12px;
            border-top: 2px solid #f0f2f5;
            margin-top: 8px;
        }

        .total-row .t-label {
            font-size: 16px;
            font-weight: 700;
            color: #1a1a1a;
        }

        .total-row .t-value {
            font-size: 20px;
            font-weight: 700;
            color: #1a73e8;
        }

        .btn-proceed {
            width: 100%;
            background-color: #1a73e8;
            color: white;
            border: none;
            padding: 14px;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            margin-top: 20px;
            transition: background 0.2s;
        }

        .btn-proceed:hover { background-color: #1557b0; }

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
    <a href="${pageContext.request.contextPath}/HomeServlet" class="logo">
        Bus<span>Book</span></a>
    <div class="nav-links">
        <a href="${pageContext.request.contextPath}/HomeServlet">Home</a>
        <a href="${pageContext.request.contextPath}/BookingServlet?action=myBookings">
            My Bookings</a>
        <a href="${pageContext.request.contextPath}/UserServlet?action=profile">
            Profile</a>
        <a href="${pageContext.request.contextPath}/UserServlet?action=logout"
           class="btn-logout">Logout</a>
    </div>
</nav>

<!-- Progress Bar -->
<div class="progress-bar">
    <div class="step done">
        <div class="step-number">✓</div>
        Select Seats
    </div>
    <div class="step-divider done"></div>
    <div class="step active">
        <div class="step-number">2</div>
        Passenger Details
    </div>
    <div class="step-divider"></div>
    <div class="step">
        <div class="step-number">3</div>
        Payment
    </div>
    <div class="step-divider"></div>
    <div class="step">
        <div class="step-number">4</div>
        Confirmation
    </div>
</div>

<form action="${pageContext.request.contextPath}/BookingServlet" method="post">
    <input type="hidden" name="action" value="confirmBooking"/>
    <input type="hidden" name="scheduleId" value="${schedule.scheduleId}"/>
    <input type="hidden" name="totalAmount" value="${totalAmount}"/>

    <!-- Pass selected seats as hidden inputs -->
    <c:forEach var="seat" items="${selectedSeats}">
        <input type="hidden" name="selectedSeats" value="${seat}"/>
    </c:forEach>

    <div class="container">

        <!-- Left Side — Passenger Forms -->
        <div>
            <c:forEach var="seat" items="${selectedSeats}" varStatus="status">
                <div class="passenger-card">
                    <h3>
                        👤 Passenger ${status.index + 1}
                        <span class="seat-badge">Seat: ${seat}</span>
                    </h3>
                    <div class="form-row">
                        <div class="form-group">
                            <label>Full Name</label>
                            <input type="text"
                                   name="passengerName_${status.index}"
                                   placeholder="Enter full name"
                                   required/>
                        </div>
                        <div class="form-group">
                            <label>Age</label>
                            <input type="number"
                                   name="passengerAge_${status.index}"
                                   placeholder="Age"
                                   min="1" max="120"
                                   required/>
                        </div>
                        <div class="form-group">
                            <label>Gender</label>
                            <select name="passengerGender_${status.index}"
                                    required>
                                <option value="">Select</option>
                                <option value="Male">Male</option>
                                <option value="Female">Female</option>
                                <option value="Other">Other</option>
                            </select>
                        </div>
                    </div>
                </div>
            </c:forEach>

            <%-- Show message if no seats passed --%>
            <c:if test="${empty selectedSeats}">
                <div style="background:white;padding:30px;border-radius:12px;
                            text-align:center;color:#c62828;">
                    <h3>⚠️ No seats selected!</h3>
                    <p style="margin-top:10px;">
                        <a href="${pageContext.request.contextPath}/HomeServlet"
                           style="color:#1a73e8;">Go back and search again</a>
                    </p>
                </div>
            </c:if>
        </div>

        <!-- Right Side — Summary -->
        <div class="summary-card">
            <h3>📋 Booking Summary</h3>

            <div class="summary-row">
                <span class="s-label">Route</span>
                <span class="s-value">
                    ${schedule.source} →<br/>${schedule.destination}
                </span>
            </div>
            <div class="summary-row">
                <span class="s-label">Date</span>
                <span class="s-value">${schedule.travelDate}</span>
            </div>
            <div class="summary-row">
                <span class="s-label">Departure</span>
                <span class="s-value">${schedule.departureTime}</span>
            </div>
            <div class="summary-row">
                <span class="s-label">Bus</span>
                <span class="s-value">${schedule.busName}</span>
            </div>
            <div class="summary-row">
                <span class="s-label">Seats</span>
                <span class="s-value">
                    <c:forEach var="seat" items="${selectedSeats}"
                               varStatus="st">
                        ${seat}${!st.last ? ', ' : ''}
                    </c:forEach>
                </span>
            </div>
            <div class="summary-row">
    			<span class="s-label">Passengers</span>
    			<span class="s-value">
        		<c:set var="seatCount" value="0"/>
        		<c:forEach var="s" items="${selectedSeats}">
            		<c:set var="seatCount" value="${seatCount + 1}"/>
        		</c:forEach>
        		${seatCount}
    			</span>
			</div>
            <div class="summary-row">
                <span class="s-label">Fare/Seat</span>
                <span class="s-value">₹${schedule.fare}</span>
            </div>

            <div class="total-row">
                <span class="t-label">Total</span>
                <span class="t-value">₹${totalAmount}</span>
            </div>

            <c:if test="${not empty selectedSeats}">
                <button type="submit" class="btn-proceed">
                    Proceed to Payment →
                </button>
            </c:if>
        </div>

    </div>
</form>

<!-- Footer -->
<div class="footer">
    <p>&copy; 2024 <span>BusBook</span>. All rights reserved.</p>
</div>

</body>
</html>