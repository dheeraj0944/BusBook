<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Search Results — BusBook</title>
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"/>
    <style>
        :root {
            --primary: #6c63ff;
            --primary-dark: #5a52d5;
            --secondary: #ff6584;
            --dark: #1a1a2e;
            --bg: #f8f9ff;
            --card-bg: #ffffff;
            --text: #2d3748;
            --text-light: #718096;
            --border: #e2e8f0;
            --shadow: 0 4px 20px rgba(108,99,255,0.1);
        }

        * { margin:0; padding:0; box-sizing:border-box;
            font-family:'Segoe UI',system-ui,sans-serif; }
        body { background:var(--bg); }

        .navbar {
            background: var(--dark);
            padding: 16px 60px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            position: sticky;
            top: 0;
            z-index: 100;
        }

        .logo {
            font-size: 24px;
            font-weight: 800;
            color: white;
            text-decoration: none;
        }

        .logo span { color: var(--primary); }

        .nav-links a {
            color: rgba(255,255,255,0.8);
            text-decoration: none;
            padding: 8px 14px;
            border-radius: 8px;
            font-size: 14px;
            margin-left: 4px;
            transition: all 0.2s;
        }

        .nav-links a:hover { color: white; background: rgba(255,255,255,0.1); }

        .btn-logout {
            background: var(--primary) !important;
            color: white !important;
            border-radius: 20px !important;
        }

        /* Search Bar */
        .search-bar {
            background: white;
            padding: 20px 60px;
            box-shadow: 0 2px 10px rgba(0,0,0,0.06);
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        .route-info {
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .city-name {
            font-size: 22px;
            font-weight: 800;
            color: var(--dark);
        }

        .route-arrow {
            color: var(--primary);
            font-size: 20px;
        }

        .date-badge {
            background: var(--bg);
            border: 2px solid var(--border);
            border-radius: 20px;
            padding: 6px 16px;
            font-size: 14px;
            color: var(--text-light);
            font-weight: 500;
        }

        .btn-modify {
            background: var(--primary);
            color: white;
            padding: 10px 24px;
            border-radius: 10px;
            text-decoration: none;
            font-weight: 600;
            font-size: 14px;
            display: flex;
            align-items: center;
            gap: 8px;
            transition: all 0.2s;
        }

        .btn-modify:hover {
            background: var(--primary-dark);
            transform: translateY(-1px);
        }

        /* Main Layout */
        .main-layout {
            max-width: 1200px;
            margin: 30px auto;
            padding: 0 30px;
            display: grid;
            grid-template-columns: 260px 1fr;
            gap: 24px;
        }

        /* Filter Panel */
        .filter-panel {
            background: white;
            border-radius: 16px;
            padding: 24px;
            box-shadow: var(--shadow);
            height: fit-content;
            position: sticky;
            top: 80px;
        }

        .filter-title {
            font-size: 16px;
            font-weight: 700;
            color: var(--dark);
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .filter-section {
            margin-bottom: 24px;
            padding-bottom: 24px;
            border-bottom: 1px solid var(--border);
        }

        .filter-section:last-child {
            border-bottom: none;
            margin-bottom: 0;
        }

        .filter-section h4 {
            font-size: 13px;
            font-weight: 700;
            color: var(--text-light);
            text-transform: uppercase;
            letter-spacing: 1px;
            margin-bottom: 14px;
        }

        .filter-option {
            display: flex;
            align-items: center;
            gap: 10px;
            margin-bottom: 10px;
            cursor: pointer;
        }

        .filter-option input[type="checkbox"] {
            width: 16px;
            height: 16px;
            accent-color: var(--primary);
        }

        .filter-option label {
            font-size: 14px;
            color: var(--text);
            cursor: pointer;
        }

        .sort-select {
            width: 100%;
            padding: 10px 12px;
            border: 2px solid var(--border);
            border-radius: 8px;
            font-size: 14px;
            color: var(--text);
            outline: none;
        }

        .sort-select:focus { border-color: var(--primary); }

        /* Bus Cards */
        .results-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }

        .results-count {
            font-size: 16px;
            color: var(--text-light);
            font-weight: 500;
        }

        .results-count strong {
            color: var(--primary);
            font-size: 20px;
        }

        .bus-card {
            background: white;
            border-radius: 16px;
            margin-bottom: 20px;
            box-shadow: var(--shadow);
            overflow: hidden;
            transition: all 0.3s;
            border: 2px solid transparent;
        }

        .bus-card:hover {
            border-color: var(--primary);
            box-shadow: 0 8px 30px rgba(108,99,255,0.15);
            transform: translateY(-2px);
        }

        .bus-card-main {
            padding: 24px 28px;
            display: grid;
            grid-template-columns: 2fr 1fr 1fr 1fr 1.2fr;
            align-items: center;
            gap: 20px;
        }

        .bus-name {
            font-size: 18px;
            font-weight: 800;
            color: var(--dark);
            margin-bottom: 4px;
        }

        .bus-number {
            font-size: 12px;
            color: var(--text-light);
            margin-bottom: 10px;
        }

        .bus-type-badge {
            display: inline-flex;
            align-items: center;
            gap: 4px;
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 700;
        }

        .type-ac { background:#ede9fe; color:#6d28d9; }
        .type-nonac { background:#fef3c7; color:#d97706; }
        .type-sleeper { background:#fce7f3; color:#be185d; }
        .type-semisleeper { background:#dcfce7; color:#15803d; }

        .rating-badge {
            display: inline-flex;
            align-items: center;
            gap: 4px;
            background: #fef9c3;
            color: #854d0e;
            padding: 3px 8px;
            border-radius: 6px;
            font-size: 12px;
            font-weight: 700;
            margin-left: 6px;
        }

        .time-block { text-align: center; }

        .time-value {
            font-size: 22px;
            font-weight: 800;
            color: var(--dark);
        }

        .time-label {
            font-size: 11px;
            color: var(--text-light);
            text-transform: uppercase;
            letter-spacing: 0.5px;
            margin-top: 3px;
        }

        .seats-block { text-align: center; }

        .seats-value {
            font-size: 20px;
            font-weight: 800;
            color: #15803d;
        }

        .seats-value.low { color: #dc2626; }

        .book-block { text-align: right; }

        .fare-amount {
            font-size: 26px;
            font-weight: 800;
            color: var(--primary);
        }

        .fare-per {
            font-size: 13px;
            color: var(--text-light);
        }

        .btn-book-now {
            background: linear-gradient(135deg, var(--primary), var(--primary-dark));
            color: white;
            border: none;
            padding: 12px 24px;
            border-radius: 10px;
            font-size: 14px;
            font-weight: 700;
            cursor: pointer;
            width: 100%;
            margin-top: 12px;
            transition: all 0.2s;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 6px;
            text-decoration: none;
        }

        .btn-book-now:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(108,99,255,0.4);
        }

        .btn-login-book {
            display: block;
            background: var(--bg);
            color: var(--primary);
            border: 2px solid var(--primary);
            padding: 12px 24px;
            border-radius: 10px;
            font-size: 14px;
            font-weight: 700;
            text-align: center;
            text-decoration: none;
            margin-top: 12px;
            transition: all 0.2s;
        }

        .btn-login-book:hover {
            background: var(--primary);
            color: white;
        }

        /* Bus Card Details (expandable) */
        .bus-card-details {
            border-top: 1px solid var(--border);
            padding: 16px 28px;
            background: var(--bg);
            display: none;
        }

        .bus-card-details.show { display: block; }

        .details-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
        }

        .bus-photo {
            width: 100%;
            height: 120px;
            border-radius: 12px;
            border: 1px solid var(--border);
            background: radial-gradient(circle at top right, rgba(108,99,255,0.25), rgba(0,0,0,0)),
                        linear-gradient(135deg, #111827, #1f2937);
            display: flex;
            align-items: center;
            justify-content: center;
            overflow: hidden;
        }

        .bus-photo svg {
            width: 86%;
            height: 86%;
            opacity: 0.95;
        }

        .detail-section h5 {
            font-size: 12px;
            font-weight: 700;
            color: var(--text-light);
            text-transform: uppercase;
            letter-spacing: 1px;
            margin-bottom: 10px;
            display: flex;
            align-items: center;
            gap: 6px;
        }

        .amenity-tag {
            display: inline-flex;
            align-items: center;
            gap: 4px;
            background: white;
            border: 1px solid var(--border);
            border-radius: 6px;
            padding: 4px 10px;
            font-size: 12px;
            color: var(--text);
            margin: 3px;
        }

        .route-stops {
            font-size: 13px;
            color: var(--text);
            line-height: 1.8;
        }

        .refresh-stop {
            background: #ecfdf5;
            border: 1px solid #a7f3d0;
            border-radius: 8px;
            padding: 10px 14px;
            font-size: 13px;
            color: #065f46;
        }

        .btn-toggle-details {
            background: none;
            border: 1px solid var(--border);
            color: var(--primary);
            font-size: 13px;
            font-weight: 600;
            cursor: pointer;
            padding: 6px 14px;
            border-radius: 6px;
            display: flex;
            align-items: center;
            gap: 6px;
            margin-top: 8px;
            transition: all 0.2s;
        }

        .btn-toggle-details:hover {
            background: var(--primary);
            color: white;
        }

        /* No Results */
        .no-results {
            text-align: center;
            padding: 80px 20px;
            background: white;
            border-radius: 16px;
            box-shadow: var(--shadow);
        }

        .no-results i {
            font-size: 60px;
            color: var(--border);
            margin-bottom: 20px;
        }

        .no-results h3 {
            font-size: 24px;
            color: var(--dark);
            margin-bottom: 10px;
        }

        .no-results p {
            color: var(--text-light);
            margin-bottom: 24px;
        }

        .btn-search-again {
            background: var(--primary);
            color: white;
            padding: 12px 28px;
            border-radius: 10px;
            text-decoration: none;
            font-weight: 600;
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }

        .footer {
            background: var(--dark);
            color: rgba(255,255,255,0.5);
            text-align: center;
            padding: 24px;
            font-size: 14px;
            margin-top: 40px;
        }
    </style>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/premium-dark.css?v=3"/>
    <script src="${pageContext.request.contextPath}/assets/js/theme-toggle.js?v=3" defer></script>
</head>
<body>

<!-- Navbar -->
<nav class="navbar">
    <a href="${pageContext.request.contextPath}/HomeServlet" class="logo">
        <i class="fas fa-bus"></i> Bus<span>Book</span>
    </a>
    <div class="nav-links">
        <a href="${pageContext.request.contextPath}/HomeServlet">
            <i class="fas fa-home"></i> Home</a>
        <c:choose>
            <c:when test="${not empty sessionScope.loggedInUser}">
                <a href="${pageContext.request.contextPath}/BookingServlet?action=myBookings">
                    <i class="fas fa-ticket-alt"></i> My Bookings</a>
                <a href="${pageContext.request.contextPath}/UserServlet?action=profile">
                    <i class="fas fa-user"></i> Profile</a>
                <a href="${pageContext.request.contextPath}/UserServlet?action=logout"
                   class="btn-logout">Logout</a>
            </c:when>
            <c:otherwise>
                <a href="${pageContext.request.contextPath}/pages/login.jsp">Login</a>
                <a href="${pageContext.request.contextPath}/pages/register.jsp">Register</a>
            </c:otherwise>
        </c:choose>
    </div>
</nav>

<!-- Search Bar -->
<div class="search-bar">
    <div class="route-info">
        <span class="city-name">${source}</span>
        <i class="fas fa-arrow-right route-arrow"></i>
        <span class="city-name">${destination}</span>
        <span class="date-badge">
            <i class="fas fa-calendar-alt"></i> ${travelDate}
        </span>
        <c:if test="${tripType == 'roundtrip'}">
            <span class="date-badge">
                <i class="fas fa-calendar-check"></i> Return: ${returnDate}
            </span>
        </c:if>
    </div>
    <a href="${pageContext.request.contextPath}/HomeServlet?source=${source}&destination=${destination}&travelDate=${travelDate}&returnDate=${returnDate}#search"
       class="btn-modify" style="border:none;cursor:pointer;">
        <i class="fas fa-edit"></i> Modify Search
    </a>
</div>

<!-- Main Layout -->
<div class="main-layout">

    <!-- Filter Panel -->
    <div class="filter-panel">
        <div class="filter-title">
            <i class="fas fa-filter" style="color:var(--primary)"></i>
            Filters
        </div>

        <div class="filter-section">
            <h4>Bus Type</h4>
            <div class="filter-option">
                <input type="checkbox" id="ac" onchange="filterBuses()">
                <label for="ac">AC</label>
            </div>
            <div class="filter-option">
                <input type="checkbox" id="nonac" onchange="filterBuses()">
                <label for="nonac">Non-AC</label>
            </div>
            <div class="filter-option">
                <input type="checkbox" id="sleeper" onchange="filterBuses()">
                <label for="sleeper">Sleeper</label>
            </div>
            <div class="filter-option">
                <input type="checkbox" id="semisleeper" onchange="filterBuses()">
                <label for="semisleeper">Semi-Sleeper</label>
            </div>
        </div>

        <div class="filter-section">
            <h4>Departure Time</h4>
            <div class="filter-option">
                <input type="checkbox" id="morning" onchange="filterBuses()">
                <label for="morning">Morning (6AM - 12PM)</label>
            </div>
            <div class="filter-option">
                <input type="checkbox" id="afternoon" onchange="filterBuses()">
                <label for="afternoon">Afternoon (12PM - 6PM)</label>
            </div>
            <div class="filter-option">
                <input type="checkbox" id="night" onchange="filterBuses()">
                <label for="night">Night (6PM - 6AM)</label>
            </div>
        </div>

        <div class="filter-section">
            <h4>Amenities</h4>
            <div class="filter-option">
                <input type="checkbox" id="wifi" onchange="filterBuses()">
                <label for="wifi">WiFi</label>
            </div>
            <div class="filter-option">
                <input type="checkbox" id="refreshstop" onchange="filterBuses()">
                <label for="refreshstop">Refresh Stop</label>
            </div>
        </div>

        <div class="filter-section">
            <h4>Sort By</h4>
            <select class="sort-select" onchange="sortBuses(this.value)">
                <option value="default">Relevance</option>
                <option value="price-low">Price: Low to High</option>
                <option value="price-high">Price: High to Low</option>
                <option value="rating">Rating</option>
                <option value="departure">Departure Time</option>
                <option value="seats">Available Seats</option>
            </select>
        </div>
    </div>

    <!-- Results -->
    <div>
        <div class="results-header">
            <div class="results-count">
                <c:choose>
                    <c:when test="${tripType == 'roundtrip'}">
                        <strong>${scheduleList.size() + returnScheduleList.size()}</strong> buses found
                        (Onward: ${scheduleList.size()}, Return: ${returnScheduleList.size()})
                    </c:when>
                    <c:otherwise>
                        <strong>${scheduleList.size()}</strong> buses found
                    </c:otherwise>
                </c:choose>
            </div>
        </div>

        <c:choose>
            <c:when test="${not empty scheduleList}">
                <h3 style="margin: 0 0 14px; color: var(--dark);">
                    <i class="fas fa-arrow-right" style="color:var(--primary)"></i>
                    Onward Journey (${source} → ${destination})
                </h3>
                <div id="busResults" class="bus-results-container">
                    <c:forEach var="schedule" items="${scheduleList}"
                               varStatus="st">
                        <div class="bus-card"
                             data-type="${schedule.busType}"
                             data-fare="${schedule.fare}"
                             data-rating="${schedule.rating}"
                             data-departure="${schedule.departureTime}"
                             data-seats="${schedule.availableSeats}"
                             data-amenities="${schedule.amenities}"
                             data-refresh="${schedule.hasRefreshStop}">

                            <div class="bus-card-main">

                                <!-- Bus Info -->
                                <div>
                                    <div class="bus-name">
                                        ${schedule.busName}
                                        <span class="rating-badge">
                                            <i class="fas fa-star"></i>
                                            ${schedule.rating}
                                        </span>
                                    </div>
                                    <div class="bus-number">
                                        <i class="fas fa-hashtag"></i>
                                        ${schedule.busNumber}
                                    </div>
                                    <c:choose>
                                        <c:when test="${schedule.busType == 'AC'}">
                                            <span class="bus-type-badge type-ac">
                                                <i class="fas fa-snowflake"></i> AC
                                            </span>
                                        </c:when>
                                        <c:when test="${schedule.busType == 'Non-AC'}">
                                            <span class="bus-type-badge type-nonac">
                                                <i class="fas fa-wind"></i> Non-AC
                                            </span>
                                        </c:when>
                                        <c:when test="${schedule.busType == 'Sleeper'}">
                                            <span class="bus-type-badge type-sleeper">
                                                <i class="fas fa-bed"></i> Sleeper
                                            </span>
                                        </c:when>
                                        <c:otherwise>
                                            <span class="bus-type-badge type-semisleeper">
                                                <i class="fas fa-couch"></i> Semi-Sleeper
                                            </span>
                                        </c:otherwise>
                                    </c:choose>
                                    <button class="btn-toggle-details"
                                            onclick="toggleDetails('onward-${st.index}')">
                                        <i class="fas fa-info-circle"></i>
                                        Bus Details
                                    </button>
                                </div>

                                <!-- Departure -->
                                <div class="time-block">
                                    <div class="time-value">
                                        ${schedule.departureTime}
                                    </div>
                                    <div class="time-label">Departure</div>
                                </div>

                                <!-- Arrival -->
                                <div class="time-block">
                                    <div class="time-value">
                                        ${schedule.arrivalTime}
                                    </div>
                                    <div class="time-label">Arrival</div>
                                </div>

                                <!-- Seats -->
                                <div class="seats-block">
                                    <div class="seats-value
                                        ${schedule.availableSeats <= 5 ? 'low' : ''}">
                                        ${schedule.availableSeats}
                                    </div>
                                    <div class="time-label">Seats Left</div>
                                </div>

                                <!-- Book -->
                                <div class="book-block">
                                    <div class="fare-amount">
                                        ₹${schedule.fare}
                                    </div>
                                    <div class="fare-per">per seat</div>
                                    <c:choose>
                                        <c:when test="${not empty sessionScope.loggedInUser}">
                                            <a href="${pageContext.request.contextPath}/BookingServlet?action=selectSeats&scheduleId=${schedule.scheduleId}"
                                               class="btn-book-now">
                                                <i class="fas fa-ticket-alt"></i> Book Now
                                            </a>
                                        </c:when>
                                        <c:otherwise>
                                            <a href="${pageContext.request.contextPath}/pages/login.jsp"
                                               class="btn-login-book">
                                                <i class="fas fa-sign-in-alt"></i>
                                                Login to Book
                                            </a>
                                        </c:otherwise>
                                    </c:choose>
                                </div>

                            </div>

                            <!-- Expandable Details -->
                            <div class="bus-card-details" id="details-onward-${st.index}">
                                <div class="details-grid">

                                    <!-- Bus Image -->
                                    <div class="detail-section">
                                        <h5>
                                            <i class="fas fa-image"
                                               style="color:var(--primary)"></i>
                                            Bus
                                        </h5>
                                        <div class="bus-photo" aria-label="Bus image">
                                            <svg viewBox="0 0 512 256" xmlns="http://www.w3.org/2000/svg" role="img">
                                                <defs>
                                                    <linearGradient id="g" x1="0" y1="0" x2="1" y2="1">
                                                        <stop offset="0" stop-color="#7b8cff"/>
                                                        <stop offset="1" stop-color="#28d7a1"/>
                                                    </linearGradient>
                                                </defs>
                                                <rect x="32" y="64" width="448" height="128" rx="22" fill="url(#g)" opacity="0.35"/>
                                                <rect x="56" y="78" width="400" height="100" rx="18" fill="#0b1220" opacity="0.75"/>
                                                <rect x="78" y="96" width="90" height="40" rx="8" fill="#93c5fd" opacity="0.9"/>
                                                <rect x="180" y="96" width="90" height="40" rx="8" fill="#93c5fd" opacity="0.9"/>
                                                <rect x="282" y="96" width="90" height="40" rx="8" fill="#93c5fd" opacity="0.9"/>
                                                <rect x="384" y="96" width="50" height="70" rx="10" fill="#111827" opacity="0.9"/>
                                                <circle cx="140" cy="198" r="20" fill="#0b1220"/>
                                                <circle cx="140" cy="198" r="10" fill="#94a3b8"/>
                                                <circle cx="380" cy="198" r="20" fill="#0b1220"/>
                                                <circle cx="380" cy="198" r="10" fill="#94a3b8"/>
                                                <rect x="92" y="150" width="120" height="14" rx="7" fill="#22c55e" opacity="0.8"/>
                                                <rect x="220" y="150" width="90" height="14" rx="7" fill="#f59e0b" opacity="0.75"/>
                                            </svg>
                                        </div>
                                    </div>

                                    <!-- Amenities -->
                                    <div class="detail-section">
                                        <h5>
                                            <i class="fas fa-star"
                                               style="color:var(--primary)"></i>
                                            Amenities
                                        </h5>
                                        <div>
                                            <c:forTokens var="amenity"
                                                items="${schedule.amenities}"
                                                delims=",">
                                                <span class="amenity-tag">
                                                    <i class="fas fa-check"
                                                       style="color:green;font-size:10px"></i>
                                                    ${amenity}
                                                </span>
                                            </c:forTokens>
                                        </div>
                                    </div>

                                    <!-- Route Stops -->
                                    <div class="detail-section">
                                        <h5>
                                            <i class="fas fa-route"
                                               style="color:var(--primary)"></i>
                                            Route Stops
                                        </h5>
                                        <div class="route-stops">
                                            <c:choose>
                                                <c:when test="${schedule.hasRefreshStop}">
                                                    ${schedule.source} → ${schedule.refreshStopLocation} → ${schedule.destination}
                                                    <div class="time-label" style="margin-top:6px;">
                                                        Refresh stop at ${schedule.refreshStopTime}
                                                    </div>
                                                </c:when>
                                                <c:otherwise>
                                                    ${schedule.source} → ${schedule.destination}
                                                </c:otherwise>
                                            </c:choose>
                                        </div>
                                    </div>

                                    <!-- Refresh Stop -->
                                    <div class="detail-section">
                                        <h5>
                                            <i class="fas fa-coffee"
                                               style="color:var(--primary)"></i>
                                            Refresh Stop
                                        </h5>
                                        <c:choose>
                                            <c:when test="${schedule.hasRefreshStop}">
                                                <div class="refresh-stop">
                                                    <i class="fas fa-map-marker-alt"></i>
                                                    ${schedule.refreshStopLocation}
                                                    <br/>
                                                    <i class="fas fa-clock"></i>
                                                    ${schedule.refreshStopTime}
                                                </div>
                                            </c:when>
                                            <c:otherwise>
                                                <div style="color:var(--text-light);
                                                    font-size:13px;">
                                                    No refresh stop on this route
                                                </div>
                                            </c:otherwise>
                                        </c:choose>
                                    </div>

                                </div>
                            </div>

                        </div>
                    </c:forEach>
                </div>

                <c:if test="${tripType == 'roundtrip'}">
                    <div style="height:24px;"></div>
                    <h3 style="margin: 0 0 14px; color: var(--dark);">
                        <i class="fas fa-arrow-left" style="color:var(--secondary)"></i>
                        Return Journey (${destination} → ${source})
                    </h3>
                    <c:choose>
                        <c:when test="${not empty returnScheduleList}">
                            <div id="returnBusResults" class="bus-results-container">
                                <c:forEach var="schedule" items="${returnScheduleList}" varStatus="st">
                                    <div class="bus-card"
                                         data-type="${schedule.busType}"
                                         data-fare="${schedule.fare}"
                                         data-rating="${schedule.rating}"
                                         data-departure="${schedule.departureTime}"
                                         data-seats="${schedule.availableSeats}"
                                         data-amenities="${schedule.amenities}"
                                         data-refresh="${schedule.hasRefreshStop}">

                                        <div class="bus-card-main">
                                            <div>
                                                <div class="bus-name">
                                                    ${schedule.busName}
                                                    <span class="rating-badge">
                                                        <i class="fas fa-star"></i>
                                                        ${schedule.rating}
                                                    </span>
                                                </div>
                                                <div class="bus-number">
                                                    <i class="fas fa-hashtag"></i>
                                                    ${schedule.busNumber}
                                                </div>
                                                <c:choose>
                                                    <c:when test="${schedule.busType == 'AC'}">
                                                        <span class="bus-type-badge type-ac"><i class="fas fa-snowflake"></i> AC</span>
                                                    </c:when>
                                                    <c:when test="${schedule.busType == 'Non-AC'}">
                                                        <span class="bus-type-badge type-nonac"><i class="fas fa-wind"></i> Non-AC</span>
                                                    </c:when>
                                                    <c:when test="${schedule.busType == 'Sleeper'}">
                                                        <span class="bus-type-badge type-sleeper"><i class="fas fa-bed"></i> Sleeper</span>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <span class="bus-type-badge type-semisleeper"><i class="fas fa-couch"></i> Semi-Sleeper</span>
                                                    </c:otherwise>
                                                </c:choose>
                                                <button class="btn-toggle-details"
                                                        onclick="toggleDetails('return-${st.index}')">
                                                    <i class="fas fa-info-circle"></i>
                                                    Bus Details
                                                </button>
                                            </div>

                                            <div class="time-block">
                                                <div class="time-value">${schedule.departureTime}</div>
                                                <div class="time-label">Departure</div>
                                            </div>

                                            <div class="time-block">
                                                <div class="time-value">${schedule.arrivalTime}</div>
                                                <div class="time-label">Arrival</div>
                                            </div>

                                            <div class="seats-block">
                                                <div class="seats-value ${schedule.availableSeats <= 5 ? 'low' : ''}">
                                                    ${schedule.availableSeats}
                                                </div>
                                                <div class="time-label">Seats Left</div>
                                            </div>

                                            <div class="book-block">
                                                <div class="fare-amount">₹${schedule.fare}</div>
                                                <div class="fare-per">per seat</div>
                                                <c:choose>
                                                    <c:when test="${not empty sessionScope.loggedInUser}">
                                                        <a href="${pageContext.request.contextPath}/BookingServlet?action=selectSeats&scheduleId=${schedule.scheduleId}"
                                                           class="btn-book-now">
                                                            <i class="fas fa-ticket-alt"></i> Book Now
                                                        </a>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <a href="${pageContext.request.contextPath}/pages/login.jsp"
                                                           class="btn-login-book">
                                                            <i class="fas fa-sign-in-alt"></i> Login to Book
                                                        </a>
                                                    </c:otherwise>
                                                </c:choose>
                                            </div>
                                        </div>

                                        <div class="bus-card-details" id="details-return-${st.index}">
                                            <div class="details-grid">
                                                <div class="detail-section">
                                                    <h5><i class="fas fa-route" style="color:var(--primary)"></i> Route</h5>
                                                    <div class="route-stops">${schedule.source} → ${schedule.destination}</div>
                                                </div>
                                                <div class="detail-section">
                                                    <h5><i class="fas fa-star" style="color:var(--primary)"></i> Amenities</h5>
                                                    <div>
                                                        <c:forTokens var="amenity" items="${schedule.amenities}" delims=",">
                                                            <span class="amenity-tag">${amenity}</span>
                                                        </c:forTokens>
                                                    </div>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </c:forEach>
                            </div>
                        </c:when>
                        <c:otherwise>
                            <div class="no-results" style="padding:40px 20px;">
                                <h3>No return buses found</h3>
                                <p>No buses available for <strong>${destination} → ${source}</strong> on <strong>${returnDate}</strong>.</p>
                            </div>
                        </c:otherwise>
                    </c:choose>
                </c:if>
            </c:when>
            <c:otherwise>
                <div class="no-results">
                    <i class="fas fa-bus-alt"></i>
                    <h3>No buses found!</h3>
                    <p>Sorry, no buses available for
                        <strong>${source} → ${destination}</strong>
                        on <strong>${travelDate}</strong>
                    </p>
                    <a href="${pageContext.request.contextPath}/HomeServlet"
                       class="btn-search-again">
                        <i class="fas fa-search"></i> Search Again
                    </a>
                </div>
            </c:otherwise>
        </c:choose>
    </div>
</div>

<div class="footer">
    <p>© 2024 <strong style="color:var(--primary)">BusBook</strong>.
       All rights reserved.</p>
</div>

<script>
function toggleDetails(index) {
    const details = document.getElementById('details-' + index);
    details.classList.toggle('show');
}

function filterBuses() {
    const cards = document.querySelectorAll('.bus-card');
    const acChecked = document.getElementById('ac').checked;
    const nonacChecked = document.getElementById('nonac').checked;
    const sleeperChecked = document.getElementById('sleeper').checked;
    const semiChecked = document.getElementById('semisleeper').checked;
    const morningChecked = document.getElementById('morning').checked;
    const afternoonChecked = document.getElementById('afternoon').checked;
    const nightChecked = document.getElementById('night').checked;
    const wifiChecked = document.getElementById('wifi').checked;
    const refreshChecked = document.getElementById('refreshstop').checked;

    const typeFilters = [acChecked, nonacChecked, sleeperChecked, semiChecked];
    const anyTypeSelected = typeFilters.some(f => f);
    const timeFilters = [morningChecked, afternoonChecked, nightChecked];
    const anyTimeSelected = timeFilters.some(f => f);

    cards.forEach(card => {
        let show = true;
        const type = card.dataset.type;
        const departure = card.dataset.departure;
        const amenities = card.dataset.amenities || '';
        const hasRefresh = card.dataset.refresh === 'true';
        const hour = parseInt(departure.split(':')[0]);

        if (anyTypeSelected) {
            const typeMatch =
                (acChecked && type === 'AC') ||
                (nonacChecked && type === 'Non-AC') ||
                (sleeperChecked && type === 'Sleeper') ||
                (semiChecked && type === 'Semi-Sleeper');
            if (!typeMatch) show = false;
        }

        if (anyTimeSelected) {
            const timeMatch =
                (morningChecked && hour >= 6 && hour < 12) ||
                (afternoonChecked && hour >= 12 && hour < 18) ||
                (nightChecked && (hour >= 18 || hour < 6));
            if (!timeMatch) show = false;
        }

        if (wifiChecked && !amenities.includes('WiFi')) show = false;
        if (refreshChecked && !hasRefresh) show = false;

        card.style.display = show ? 'block' : 'none';
    });
}

function sortBuses(value) {
    const containers = document.querySelectorAll('.bus-results-container');
    containers.forEach(container => {
        const cards = Array.from(container.querySelectorAll('.bus-card'));
        cards.sort((a, b) => {
            if (value === 'price-low')
                return parseFloat(a.dataset.fare) - parseFloat(b.dataset.fare);
            if (value === 'price-high')
                return parseFloat(b.dataset.fare) - parseFloat(a.dataset.fare);
            if (value === 'rating')
                return parseFloat(b.dataset.rating) - parseFloat(a.dataset.rating);
            if (value === 'seats')
                return parseInt(b.dataset.seats) - parseInt(a.dataset.seats);
            if (value === 'departure')
                return a.dataset.departure.localeCompare(b.dataset.departure);
            return 0;
        });
        cards.forEach(card => container.appendChild(card));
    });
}
</script>

</body>
</html>