<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Select Seats — BusBook</title>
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

        .container {
            max-width: 1000px;
            margin: 30px auto;
            padding: 0 20px;
            flex: 1;
            width: 100%;
            display: grid;
            grid-template-columns: 1fr 340px;
            gap: 24px;
            align-items: start;
        }

        .bus-info-card {
            background: white;
            border-radius: 12px;
            padding: 20px 24px;
            box-shadow: 0 2px 12px rgba(0,0,0,0.08);
            margin-bottom: 20px;
        }

        .bus-info-card h3 {
            font-size: 18px;
            color: #1a73e8;
            margin-bottom: 12px;
        }

        .bus-info-grid {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 10px;
        }

        .info-item .label {
            font-size: 12px;
            color: #888;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .info-item .value {
            font-size: 15px;
            font-weight: 600;
            color: #1a1a1a;
            margin-top: 2px;
        }

        .seat-map-card {
            background: white;
            border-radius: 12px;
            padding: 24px;
            box-shadow: 0 2px 12px rgba(0,0,0,0.08);
        }

        .seat-map-card h3 {
            font-size: 18px;
            color: #1a73e8;
            margin-bottom: 20px;
        }

        .seat-legend {
            display: flex;
            gap: 20px;
            margin-bottom: 24px;
            flex-wrap: wrap;
        }

        .legend-item {
            display: flex;
            align-items: center;
            gap: 8px;
            font-size: 13px;
            color: #555;
        }

        .legend-box {
            width: 28px;
            height: 28px;
            border-radius: 6px;
            border: 2px solid transparent;
        }

        .legend-available { background-color: #e8f5e9; border-color: #2e7d32; }
        .legend-booked    { background-color: #ffebee; border-color: #c62828; }
        .legend-selected  { background-color: #1a73e8; border-color: #1557b0; }

        .bus-layout {
            border: 2px solid #e0e0e0;
            border-radius: 12px;
            padding: 20px;
        }

        .driver-section {
            text-align: right;
            margin-bottom: 16px;
        }

        .driver-icon {
            background: #f5f5f5;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            padding: 6px 14px;
            display: inline-block;
            font-size: 16px;
        }

        /* Bus seat layout:
           Col: [S1][S2] [AISLE] [S3][S4]
           5 columns in grid: seat, seat, aisle, seat, seat */
        .seats-grid {
            display: grid;
            grid-template-columns: repeat(5, 52px);
            gap: 8px;
            justify-content: center;
        }

        .seat {
            width: 52px;
            height: 52px;
            border-radius: 8px;
            border: 2px solid #2e7d32;
            background-color: #e8f5e9;
            cursor: pointer;
            font-size: 11px;
            font-weight: 600;
            color: #2e7d32;
            display: flex;
            align-items: center;
            justify-content: center;
            transition: all 0.2s;
            user-select: none;
        }

        .seat:hover {
            background-color: #c8e6c9;
            transform: scale(1.05);
        }

        .seat.booked {
            background-color: #ffebee;
            border-color: #c62828;
            color: #c62828;
            cursor: not-allowed;
        }

        .seat.booked:hover { transform: none; }

        .seat.selected {
            background-color: #1a73e8;
            border-color: #1557b0;
            color: white;
        }

        .seat.aisle {
            background: transparent;
            border: none;
            cursor: default;
            pointer-events: none;
        }

        .seat.aisle:hover { transform: none; }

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
        .summary-row .s-value { font-weight: 600; color: #1a1a1a; }

        .selected-seats-display {
            background: #f0f2f5;
            border-radius: 8px;
            padding: 12px;
            margin: 16px 0;
            min-height: 48px;
            font-size: 14px;
            color: #555;
            word-break: break-all;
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

        .btn-proceed:disabled {
            background-color: #b0bec5;
            cursor: not-allowed;
        }

        .alert {
            padding: 12px 16px;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 500;
            margin-bottom: 16px;
            background-color: #ffebee;
            color: #c62828;
            border-left: 4px solid #c62828;
        }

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
        Bus<span>Book</span>
    </a>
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

<form action="${pageContext.request.contextPath}/BookingServlet"
      method="post" id="seatForm">
    <input type="hidden" name="action" value="passengerDetails"/>
    <input type="hidden" name="scheduleId" value="${schedule.scheduleId}"/>

    <div class="container">

        <!-- Left Side -->
        <div>
            <!-- Bus Info Card -->
            <div class="bus-info-card">
                <h3>🚌 Journey Details</h3>
                <div class="bus-info-grid">
                    <div class="info-item">
                        <div class="label">Bus Name</div>
                        <div class="value">${schedule.busName}</div>
                    </div>
                    <div class="info-item">
                        <div class="label">Bus Number</div>
                        <div class="value">${schedule.busNumber}</div>
                    </div>
                    <div class="info-item">
                        <div class="label">From</div>
                        <div class="value">${schedule.source}</div>
                    </div>
                    <div class="info-item">
                        <div class="label">To</div>
                        <div class="value">${schedule.destination}</div>
                    </div>
                    <div class="info-item">
                        <div class="label">Date</div>
                        <div class="value">${schedule.travelDate}</div>
                    </div>
                    <div class="info-item">
                        <div class="label">Departure</div>
                        <div class="value">${schedule.departureTime}</div>
                    </div>
                    <div class="info-item">
                        <div class="label">Bus Type</div>
                        <div class="value">${schedule.busType}</div>
                    </div>
                    <div class="info-item">
                        <div class="label">Fare Per Seat</div>
                        <div class="value">₹${schedule.fare}</div>
                    </div>
                </div>
            </div>

            <!-- Seat Map Card -->
            <div class="seat-map-card">
                <h3>💺 Select Your Seats</h3>

                <c:if test="${not empty errorMessage}">
                    <div class="alert">${errorMessage}</div>
                </c:if>

                <!-- Legend -->
                <div class="seat-legend">
                    <div class="legend-item">
                        <div class="legend-box legend-available"></div>
                        Available
                    </div>
                    <div class="legend-item">
                        <div class="legend-box legend-booked"></div>
                        Booked
                    </div>
                    <div class="legend-item">
                        <div class="legend-box legend-selected"></div>
                        Selected
                    </div>
                </div>

                <!-- Bus Layout -->
                <div class="bus-layout">
                    <div class="driver-section">
                        <span class="driver-icon">🚗 Driver</span>
                    </div>
                    <div class="seats-grid" id="seatsGrid">
                        <!-- Generated by JS -->
                    </div>
                </div>
            </div>
        </div>

        <!-- Right Side — Summary -->
        <div class="summary-card">
            <h3>📋 Booking Summary</h3>

            <div class="summary-row">
                <span class="s-label">Route</span>
                <span class="s-value">
                    ${schedule.source} → ${schedule.destination}
                </span>
            </div>
            <div class="summary-row">
                <span class="s-label">Date</span>
                <span class="s-value">${schedule.travelDate}</span>
            </div>
            <div class="summary-row">
                <span class="s-label">Fare/Seat</span>
                <span class="s-value">₹${schedule.fare}</span>
            </div>
            <div class="summary-row">
                <span class="s-label">Selected Seats</span>
                <span class="s-value" id="seatCount">0</span>
            </div>
            <div class="summary-row">
                <span class="s-label">Booking Limit</span>
                <span class="s-value">Max ${maxSeatsPerBooking} seats</span>
            </div>

            <div class="selected-seats-display" id="selectedSeatsDisplay">
                No seats selected
            </div>

            <div class="total-row">
                <span class="t-label">Total Amount</span>
                <span class="t-value" id="totalAmount">₹0</span>
            </div>

            <button type="submit" class="btn-proceed"
                    id="proceedBtn" disabled>
                Proceed to Passenger Details →
            </button>
        </div>

    </div>
</form>

<!-- Footer -->
<div class="footer">
    <p>&copy; 2024 <span>BusBook</span>. All rights reserved.</p>
</div>

<script>
    // Total seats available for this schedule
    const totalSeats = ${schedule.availableSeats};
    const farePerSeat = ${schedule.fare};
    const maxSeatsPerBooking = ${maxSeatsPerBooking};

    // Already booked seats
    const bookedSeatsList = [
        <c:forEach var="seat" items="${bookedSeats}" varStatus="status">
            "${seat}"${!status.last ? ',' : ''}
        </c:forEach>
    ];

    let selectedSeats = [];

    function generateSeats() {
        const grid = document.getElementById('seatsGrid');
        grid.innerHTML = '';

        for (let i = 1; i <= totalSeats; i++) {
            // Column position in a 4-seat-per-row layout
            // Row layout: [S1][S2] [AISLE] [S3][S4]
            const posInRow = (i - 1) % 4;

            // Insert aisle after 2nd seat of each row
            if (posInRow === 2) {
                const aisle = document.createElement('div');
                aisle.className = 'seat aisle';
                aisle.textContent = '';
                grid.appendChild(aisle);
            }

            const seatNum = 'S' + i;
            const seatEl = document.createElement('div');
            seatEl.className = 'seat';
            seatEl.textContent = seatNum;
            seatEl.dataset.seat = seatNum;

            if (bookedSeatsList.includes(seatNum)) {
                seatEl.classList.add('booked');
                seatEl.title = 'Already booked';
            } else {
                seatEl.addEventListener('click', () => toggleSeat(seatEl, seatNum));
                seatEl.title = 'Click to select';
            }

            grid.appendChild(seatEl);
        }
    }

    function toggleSeat(seatEl, seatNum) {
        if (seatEl.classList.contains('selected')) {
            seatEl.classList.remove('selected');
            selectedSeats = selectedSeats.filter(s => s !== seatNum);
        } else {
            if (selectedSeats.length >= maxSeatsPerBooking) {
                alert('You can select up to ' + maxSeatsPerBooking + ' seats per booking.');
                return;
            }
            seatEl.classList.add('selected');
            selectedSeats.push(seatNum);
        }
        updateSummary();
    }

    function updateSummary() {
        const count = selectedSeats.length;
        const total = count * farePerSeat;

        document.getElementById('seatCount').textContent = count;
        document.getElementById('totalAmount').textContent = '₹' + total.toFixed(2);
        document.getElementById('selectedSeatsDisplay').textContent =
            count > 0 ? selectedSeats.join(', ') : 'No seats selected';

        // Remove old hidden inputs
        const form = document.getElementById('seatForm');
        form.querySelectorAll('input[name="selectedSeats"]')
            .forEach(el => el.remove());

        // Add fresh hidden inputs
        selectedSeats.forEach(seat => {
            const input = document.createElement('input');
            input.type = 'hidden';
            input.name = 'selectedSeats';
            input.value = seat;
            form.appendChild(input);
        });

        document.getElementById('proceedBtn').disabled = count === 0;
    }

    // Generate seats on page load
    generateSeats();
</script>

</body>
</html>