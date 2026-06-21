<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>My Bookings — BusBook</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"/>
    <style>
        :root {
            --primary: #6c63ff;
            --primary-dark: #5a52d5;
            --dark: #1a1a2e;
            --bg: #f8f9ff;
            --border: #e2e8f0;
            --text: #2d3748;
            --text-light: #718096;
            --shadow: 0 4px 20px rgba(108,99,255,0.1);
        }

        * { margin:0; padding:0; box-sizing:border-box;
            font-family:'Segoe UI',system-ui,sans-serif; }
        body { background:var(--bg); min-height:100vh;
               display:flex; flex-direction:column; }

        .navbar {
            background: var(--dark);
            padding: 16px 60px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .logo { font-size:24px; font-weight:800; color:white;
                text-decoration:none; }
        .logo span { color:var(--primary); }

        .nav-links a {
            color:rgba(255,255,255,0.8); text-decoration:none;
            padding:8px 14px; border-radius:8px;
            font-size:14px; margin-left:4px; transition:all 0.2s;
        }

        .nav-links a:hover { color:white; background:rgba(255,255,255,0.1); }
        .btn-logout { background:var(--primary)!important;
                      color:white!important; border-radius:20px!important; }

        .container {
            max-width: 960px;
            margin: 40px auto;
            padding: 0 20px;
            flex: 1;
            width: 100%;
        }

        .page-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 32px;
        }

        .page-title {
            font-size: 28px;
            font-weight: 800;
            color: var(--dark);
        }

        .page-subtitle {
            font-size: 14px;
            color: var(--text-light);
            margin-top: 4px;
        }

        .btn-new-booking {
            background: linear-gradient(135deg, var(--primary), var(--primary-dark));
            color: white;
            padding: 12px 24px;
            border-radius: 12px;
            text-decoration: none;
            font-weight: 700;
            font-size: 14px;
            display: flex;
            align-items: center;
            gap: 8px;
            transition: all 0.2s;
        }

        .btn-new-booking:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(108,99,255,0.3);
        }

        /* Filter Tabs */
        .filter-tabs {
            display: flex;
            gap: 8px;
            margin-bottom: 24px;
        }

        .filter-tab {
            padding: 8px 20px;
            border-radius: 25px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            border: 2px solid var(--border);
            background: white;
            color: var(--text-light);
            transition: all 0.2s;
        }

        .filter-tab.active {
            background: var(--primary);
            border-color: var(--primary);
            color: white;
        }

        /* Alert */
        .alert {
            padding: 14px 16px;
            border-radius: 10px;
            font-size: 14px;
            font-weight: 500;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .alert-success {
            background: #f0fdf4;
            color: #15803d;
            border-left: 4px solid #22c55e;
        }

        .alert-error {
            background: #fef2f2;
            color: #dc2626;
            border-left: 4px solid #ef4444;
        }

        /* Booking Card */
        .booking-card {
            background: white;
            border-radius: 16px;
            box-shadow: var(--shadow);
            margin-bottom: 20px;
            overflow: hidden;
            transition: all 0.3s;
            border: 2px solid transparent;
        }

        .booking-card:hover {
            border-color: var(--primary);
            transform: translateY(-2px);
            box-shadow: 0 8px 30px rgba(108,99,255,0.15);
        }

        .card-header {
            padding: 16px 24px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            background: linear-gradient(135deg, var(--dark), #0f3460);
        }

        .booking-id {
            color: white;
            font-size: 14px;
            font-weight: 700;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .booking-id i { color: var(--primary); }

        .status-badge {
            padding: 5px 14px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 700;
            display: flex;
            align-items: center;
            gap: 5px;
        }

        .status-confirmed {
            background: #dcfce7;
            color: #15803d;
        }

        .status-cancelled {
            background: #fee2e2;
            color: #dc2626;
        }

        .card-body {
            padding: 24px;
        }

        .route-row {
            display: flex;
            align-items: center;
            gap: 20px;
            margin-bottom: 20px;
        }

        .city-block { flex: 1; }

        .city-name {
            font-size: 22px;
            font-weight: 800;
            color: var(--dark);
        }

        .city-time {
            font-size: 13px;
            color: var(--text-light);
            margin-top: 3px;
        }

        .route-middle {
            flex: 1;
            text-align: center;
        }

        .route-line {
            display: flex;
            align-items: center;
            gap: 8px;
            justify-content: center;
            color: var(--text-light);
            font-size: 13px;
        }

        .route-line::before, .route-line::after {
            content: '';
            flex: 1;
            height: 2px;
            background: var(--border);
        }

        .route-line i { color: var(--primary); }

        .bus-name-label {
            font-size: 12px;
            color: var(--text-light);
            margin-top: 6px;
            font-weight: 500;
        }

        .info-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 16px;
            padding-top: 16px;
            border-top: 1px solid var(--border);
        }

        .info-item .i-label {
            font-size: 11px;
            color: var(--text-light);
            text-transform: uppercase;
            letter-spacing: 0.5px;
            font-weight: 600;
        }

        .info-item .i-value {
            font-size: 14px;
            font-weight: 700;
            color: var(--dark);
            margin-top: 4px;
        }

        .card-footer {
            padding: 16px 24px;
            background: var(--bg);
            border-top: 1px solid var(--border);
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .amount {
            font-size: 24px;
            font-weight: 800;
            color: var(--primary);
        }

        .amount span {
            font-size: 13px;
            font-weight: 400;
            color: var(--text-light);
        }

        .card-actions {
            display: flex;
            gap: 10px;
        }

        .btn-view {
            background: var(--primary);
            color: white;
            padding: 9px 20px;
            border-radius: 10px;
            text-decoration: none;
            font-size: 13px;
            font-weight: 700;
            display: flex;
            align-items: center;
            gap: 6px;
            transition: all 0.2s;
        }

        .btn-view:hover { background: var(--primary-dark); }

        .btn-pdf {
            background: #f0fdf4;
            color: #15803d;
            border: 2px solid #bbf7d0;
            padding: 9px 20px;
            border-radius: 10px;
            text-decoration: none;
            font-size: 13px;
            font-weight: 700;
            display: flex;
            align-items: center;
            gap: 6px;
            transition: all 0.2s;
        }

        .btn-pdf:hover { background: #dcfce7; }

        .btn-cancel {
            background: #fef2f2;
            color: #dc2626;
            border: 2px solid #fecaca;
            padding: 9px 20px;
            border-radius: 10px;
            text-decoration: none;
            font-size: 13px;
            font-weight: 700;
            display: flex;
            align-items: center;
            gap: 6px;
            transition: all 0.2s;
        }

        .btn-cancel:hover { background: #fee2e2; }

        .btn-review {
            background: #fefce8;
            color: #854d0e;
            border: 2px solid #fde047;
            padding: 9px 20px;
            border-radius: 10px;
            text-decoration: none;
            font-size: 13px;
            font-weight: 700;
            display: flex;
            align-items: center;
            gap: 6px;
            transition: all 0.2s;
        }

        .btn-review:hover { background: #fef9c3; }

        /* No Bookings */
        .no-bookings {
            text-align: center;
            padding: 80px 20px;
            background: white;
            border-radius: 20px;
            box-shadow: var(--shadow);
        }

        .no-bookings-icon {
            width: 100px;
            height: 100px;
            background: var(--bg);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 24px;
            font-size: 40px;
        }

        .no-bookings h3 {
            font-size: 24px;
            font-weight: 800;
            color: var(--dark);
            margin-bottom: 10px;
        }

        .no-bookings p {
            font-size: 15px;
            color: var(--text-light);
            margin-bottom: 28px;
        }

        .btn-book-first {
            background: linear-gradient(135deg, var(--primary), var(--primary-dark));
            color: white;
            padding: 14px 32px;
            border-radius: 12px;
            text-decoration: none;
            font-weight: 700;
            font-size: 15px;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            transition: all 0.2s;
        }

        .btn-book-first:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(108,99,255,0.4);
        }

        .footer {
            background: var(--dark);
            color: rgba(255,255,255,0.5);
            text-align: center;
            padding: 20px;
            font-size: 14px;
            margin-top: 40px;
        }
    </style>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/premium-dark.css"/>
    <script src="${pageContext.request.contextPath}/assets/js/theme-toggle.js" defer></script>
</head>
<body>

<nav class="navbar">
    <a href="${pageContext.request.contextPath}/HomeServlet" class="logo">
        <i class="fas fa-bus"></i> Bus<span>Book</span>
    </a>
    <div class="nav-links">
        <a href="${pageContext.request.contextPath}/HomeServlet">
            <i class="fas fa-home"></i> Home</a>
        <a href="${pageContext.request.contextPath}/UserServlet?action=profile">
            <i class="fas fa-user"></i> Profile</a>
        <a href="${pageContext.request.contextPath}/UserServlet?action=logout"
           class="btn-logout">
            <i class="fas fa-sign-out-alt"></i> Logout</a>
    </div>
</nav>

<div class="container">

    <div class="page-header">
        <div>
            <div class="page-title">
                <i class="fas fa-ticket-alt"
                   style="color:var(--primary)"></i> My Bookings
            </div>
            <div class="page-subtitle">
                View and manage all your bus tickets
            </div>
        </div>
        <a href="${pageContext.request.contextPath}/HomeServlet"
           class="btn-new-booking">
            <i class="fas fa-plus"></i> Book New Ticket
        </a>
    </div>

    <!-- Alerts -->
    <c:if test="${not empty successMessage}">
        <div class="alert alert-success">
            <i class="fas fa-check-circle"></i> ${successMessage}
        </div>
    </c:if>
    <c:if test="${not empty errorMessage}">
        <div class="alert alert-error">
            <i class="fas fa-exclamation-circle"></i> ${errorMessage}
        </div>
    </c:if>

    <c:choose>
        <c:when test="${not empty bookingList}">

            <!-- Filter Tabs -->
            <div class="filter-tabs">
                <button class="filter-tab active"
                        onclick="filterBookings('all', this)">
                    All Bookings
                </button>
                <button class="filter-tab"
                        onclick="filterBookings('CONFIRMED', this)">
                    <i class="fas fa-check-circle"></i> Confirmed
                </button>
                <button class="filter-tab"
                        onclick="filterBookings('CANCELLED', this)">
                    <i class="fas fa-times-circle"></i> Cancelled
                </button>
            </div>

            <div id="bookingsList">
                <c:forEach var="booking" items="${bookingList}">
                    <div class="booking-card"
                         data-status="${booking.status}">

                        <!-- Card Header -->
                        <div class="card-header">
                            <div class="booking-id">
                                <i class="fas fa-hashtag"></i>
                                Booking #${booking.bookingId}
                            </div>
                            <span class="status-badge
                                ${booking.status == 'CONFIRMED' ?
                                'status-confirmed' : 'status-cancelled'}">
                                <i class="fas ${booking.status == 'CONFIRMED' ?
                                    'fa-check-circle' : 'fa-times-circle'}"></i>
                                ${booking.status}
                            </span>
                        </div>

                        <!-- Card Body -->
                        <div class="card-body">
                            <div class="route-row">
                                <div class="city-block">
                                    <div class="city-name">
                                        ${booking.source}
                                    </div>
                                    <div class="city-time">
                                        <i class="fas fa-clock"
                                           style="color:var(--primary)"></i>
                                        ${booking.departureTime}
                                    </div>
                                </div>

                                <div class="route-middle">
                                    <div class="route-line">
                                        <i class="fas fa-bus"></i>
                                    </div>
                                    <div class="bus-name-label">
                                        ${booking.busName}
                                    </div>
                                </div>

                                <div class="city-block"
                                     style="text-align:right">
                                    <div class="city-name">
                                        ${booking.destination}
                                    </div>
                                    <div class="city-time">
                                        <i class="fas fa-clock"
                                           style="color:var(--primary)"></i>
                                        ${booking.arrivalTime}
                                    </div>
                                </div>
                            </div>

                            <div class="info-grid">
                                <div class="info-item">
                                    <div class="i-label">Travel Date</div>
                                    <div class="i-value">
                                        ${booking.travelDate}
                                    </div>
                                </div>
                                <div class="info-item">
                                    <div class="i-label">Bus Type</div>
                                    <div class="i-value">
                                        ${booking.busType}
                                    </div>
                                </div>
                                <div class="info-item">
                                    <div class="i-label">Passengers</div>
                                    <div class="i-value">
                                        ${booking.totalPassengers}
                                    </div>
                                </div>
                                <div class="info-item">
                                    <div class="i-label">Booked On</div>
                                    <div class="i-value">
                                        ${booking.bookingDate}
                                    </div>
                                </div>
                            </div>
                        </div>

                        <!-- Card Footer -->
                        <div class="card-footer">
                            <div class="amount">
                                ₹${booking.totalAmount}
                                <span>total</span>
                            </div>
                            <div class="card-actions">
                                <a href="${pageContext.request.contextPath}/BookingServlet?action=bookingDetails&bookingId=${booking.bookingId}"
                                   class="btn-view">
                                    <i class="fas fa-eye"></i> View
                                </a>
                                <a href="${pageContext.request.contextPath}/PDFTicketServlet?bookingId=${booking.bookingId}"
                                   class="btn-pdf">
                                    <i class="fas fa-download"></i> PDF
                                </a>
                                <c:if test="${booking.status == 'CONFIRMED'}">
                                    <a href="${pageContext.request.contextPath}/CancellationServlet?action=showCancel&bookingId=${booking.bookingId}"
                                       class="btn-cancel">
                                        <i class="fas fa-times"></i> Cancel
                                    </a>
                                </c:if>
                            </div>
                        </div>

                    </div>
                </c:forEach>
            </div>

        </c:when>

        <c:otherwise>
            <div class="no-bookings">
                <div class="no-bookings-icon">🎟️</div>
                <h3>No bookings yet!</h3>
                <p>You haven't booked any bus tickets yet.
                   Start your journey today!</p>
                <a href="${pageContext.request.contextPath}/HomeServlet"
                   class="btn-book-first">
                    <i class="fas fa-bus"></i>
                    Book Your First Ticket
                </a>
            </div>
        </c:otherwise>
    </c:choose>

</div>

<div class="footer">
    <p>© 2024 <strong style="color:var(--primary)">BusBook</strong>.
       All rights reserved.</p>
</div>

<script>
function filterBookings(status, btn) {
    document.querySelectorAll('.filter-tab')
            .forEach(t => t.classList.remove('active'));
    btn.classList.add('active');

    const cards = document.querySelectorAll('.booking-card');
    cards.forEach(card => {
        if (status === 'all' || card.dataset.status === status) {
            card.style.display = 'block';
        } else {
            card.style.display = 'none';
        }
    });
}
</script>

</body>
</html>