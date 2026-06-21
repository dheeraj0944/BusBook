<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>BusBook — Smart Bus Booking Platform</title>
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"/>
    <style>
        :root {
            --primary: #2563eb;
            --primary-dark: #1d4ed8;
            --secondary: #7c3aed;
            --accent: #f97316;
            --dark: #0f172a;
            --darker: #1e293b;
            --card-bg: #ffffff;
            --bg: #eef4ff;
            --text: #0f172a;
            --text-light: #475569;
            --border: #dbe5f4;
            --shadow: 0 10px 26px rgba(15,23,42,0.08);
            --shadow-lg: 0 16px 38px rgba(15,23,42,0.13);
        }

        * { margin:0; padding:0; box-sizing:border-box;
            font-family:'Segoe UI',system-ui,sans-serif; }

        body {
            background:
                radial-gradient(circle at 10% 8%, #dbeafe 0%, transparent 32%),
                radial-gradient(circle at 88% 4%, #ede9fe 0%, transparent 30%),
                linear-gradient(180deg, #f8fbff 0%, var(--bg) 45%, #f4f7ff 100%);
            color:var(--text);
        }

        /* ── Navbar ── */
        .navbar {
            background: rgba(15,23,42,0.94);
            backdrop-filter: blur(10px);
            padding: 16px 60px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            position: fixed;
            width: 100%;
            top: 0;
            z-index: 1000;
            border-bottom: 1px solid rgba(255,255,255,0.1);
        }

        .logo {
            font-size: 28px;
            font-weight: 800;
            color: white;
            text-decoration: none;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .logo span { color: var(--primary); }
        .logo i { color: var(--accent); }

        .nav-links {
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .nav-links a {
            color: rgba(255,255,255,0.8);
            text-decoration: none;
            padding: 8px 16px;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 500;
            transition: all 0.2s;
        }

        .nav-links a:hover {
            color: white;
            background: rgba(255,255,255,0.1);
        }

        .btn-nav-primary {
            background: var(--primary) !important;
            color: white !important;
            padding: 10px 20px !important;
            border-radius: 25px !important;
            font-weight: 600 !important;
        }

        .btn-nav-primary:hover {
            background: var(--primary-dark) !important;
            transform: translateY(-1px);
        }

        .btn-nav-outline {
            border: 2px solid rgba(255,255,255,0.3) !important;
            color: white !important;
        }

        /* ── Hero ── */
        .hero {
            min-height: 86vh;
            background: linear-gradient(135deg, #0f172a 0%, #1d4ed8 52%, #4f46e5 100%);
            display: grid;
            grid-template-columns: 1.1fr 0.9fr;
            align-items: center;
            gap: 40px;
            padding: 120px 60px 70px;
            position: relative;
            overflow: hidden;
        }

        .hero::before {
            content: '';
            position: absolute;
            width: 540px;
            height: 540px;
            background: radial-gradient(circle,
                rgba(14,165,233,0.35) 0%, transparent 72%);
            top: -120px;
            right: -130px;
            border-radius: 50%;
        }

        .hero::after {
            content: '';
            position: absolute;
            width: 360px;
            height: 360px;
            background: radial-gradient(circle,
                rgba(139,92,246,0.26) 0%, transparent 75%);
            bottom: -80px;
            left: 40%;
            border-radius: 50%;
        }

        .hero-content {
            max-width: 640px;
            z-index: 1;
        }

        .hero-badge {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            background: rgba(255,255,255,0.14);
            border: 1px solid rgba(255,255,255,0.35);
            color: #e2e8f0;
            padding: 8px 16px;
            border-radius: 25px;
            font-size: 13px;
            font-weight: 600;
            margin-bottom: 24px;
        }

        .hero h1 {
            font-size: 58px;
            font-weight: 800;
            color: white;
            line-height: 1.1;
            margin-bottom: 18px;
        }

        .hero h1 span {
            background: linear-gradient(135deg, #7dd3fc, #c4b5fd);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .hero p {
            font-size: 18px;
            color: rgba(255,255,255,0.84);
            line-height: 1.75;
            margin-bottom: 28px;
        }

        .hero-actions {
            display: flex;
            flex-wrap: wrap;
            gap: 12px;
            margin-bottom: 26px;
        }

        .hero-btn {
            padding: 12px 20px;
            border-radius: 12px;
            font-size: 14px;
            text-decoration: none;
            font-weight: 700;
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }

        .hero-btn-primary {
            background: white;
            color: #0f172a;
            box-shadow: 0 10px 26px rgba(0,0,0,0.15);
        }

        .hero-btn-outline {
            border: 1px solid rgba(255,255,255,0.4);
            color: white;
            background: rgba(255,255,255,0.08);
        }

        .hero-highlights {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 12px;
            max-width: 620px;
        }

        .hero-chip {
            background: rgba(255,255,255,0.12);
            border: 1px solid rgba(255,255,255,0.2);
            border-radius: 12px;
            padding: 10px 12px;
            color: white;
            font-size: 12px;
            line-height: 1.45;
        }

        .hero-chip strong {
            font-size: 16px;
            display: block;
            margin-bottom: 2px;
        }

        .hero-visual {
            z-index: 1;
            display: flex;
            justify-content: center;
        }

        .hero-panel {
            width: 100%;
            max-width: 440px;
            border-radius: 22px;
            background: rgba(255,255,255,0.98);
            box-shadow: 0 20px 44px rgba(3, 7, 18, 0.3);
            overflow: hidden;
        }

        .hero-panel-top {
            background: linear-gradient(135deg, #0ea5e9, #6366f1);
            color: white;
            padding: 18px;
        }

        .hero-panel-top h4 {
            font-size: 18px;
            margin-bottom: 6px;
        }

        .hero-panel-top p {
            color: rgba(255,255,255,0.9);
            font-size: 13px;
            margin: 0;
        }

        .hero-route {
            padding: 16px 18px;
            border-bottom: 1px solid #e2e8f0;
        }

        .hero-route:last-child {
            border-bottom: none;
        }

        .hero-route-head {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 8px;
        }

        .hero-route-name {
            font-size: 15px;
            color: #0f172a;
            font-weight: 700;
        }

        .hero-route-price {
            font-size: 16px;
            color: #0284c7;
            font-weight: 800;
        }

        .hero-route-meta {
            font-size: 12px;
            color: #64748b;
            display: flex;
            gap: 14px;
        }

        .hero-panel-footer {
            padding: 16px 18px;
            background: #f8fafc;
            color: #334155;
            font-size: 13px;
            font-weight: 600;
        }

        .hero-panel-footer i {
            color: #16a34a;
            margin-right: 6px;
        }

        .hero-social-proof {
            margin-top: 18px;
            display: flex;
            align-items: center;
            gap: 14px;
            color: rgba(255,255,255,0.88);
            font-size: 13px;
        }

        .hero-avatars {
            display: flex;
            align-items: center;
        }

        .hero-avatars span {
            width: 30px;
            height: 30px;
            border-radius: 50%;
            border: 2px solid rgba(255,255,255,0.7);
            display: inline-flex;
            align-items: center;
            justify-content: center;
            font-size: 11px;
            font-weight: 700;
            color: #0f172a;
            background: #e2e8f0;
            margin-right: -8px;
        }

        .hero-avatars span:nth-child(2) { background: #bae6fd; }
        .hero-avatars span:nth-child(3) { background: #ddd6fe; }
        .hero-avatars span:nth-child(4) { background: #fde68a; }

        .stat-item {
            text-align: center;
        }

        .stat-item .number {
            font-size: 28px;
            font-weight: 800;
            color: white;
        }

        .stat-item .label {
            font-size: 13px;
            color: rgba(255,255,255,0.6);
            margin-top: 2px;
        }

        /* ── Search Card ── */
        .search-section {
            padding: 0 60px;
            margin-top: -80px;
            position: relative;
            z-index: 10;
        }

        .search-card {
            background: rgba(255,255,255,0.92);
            backdrop-filter: blur(8px);
            border-radius: 24px;
            padding: 40px 48px;
            box-shadow: var(--shadow-lg);
            max-width: 1100px;
            margin: 0 auto;
            border: 1px solid var(--border);
        }

        .search-tabs {
            display: flex;
            gap: 8px;
            margin-bottom: 32px;
        }

        .search-tab {
            padding: 10px 20px;
            border-radius: 25px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            border: 2px solid var(--border);
            background: transparent;
            color: var(--text-light);
            transition: all 0.2s;
        }

        .search-tab.active {
            background: var(--primary);
            border-color: var(--primary);
            color: white;
        }

        .search-form {
            display: grid;
            grid-template-columns: 1fr 1fr 1fr auto;
            gap: 16px;
            align-items: end;
        }

        .search-form.round-trip {
            grid-template-columns: 1fr 1fr 1fr 1fr auto;
        }

        .hidden { display: none !important; }

        .form-group {
            display: flex;
            flex-direction: column;
            gap: 8px;
        }

        .form-group label {
            font-size: 12px;
            font-weight: 700;
            color: var(--text-light);
            text-transform: uppercase;
            letter-spacing: 1px;
            display: flex;
            align-items: center;
            gap: 6px;
        }

        .form-group label i {
            color: var(--primary);
        }

        .input-wrapper {
            position: relative;
        }

        .form-group select,
        .form-group input[type="date"] {
            width: 100%;
            padding: 14px 16px;
            border: 2px solid var(--border);
            border-radius: 12px;
            font-size: 15px;
            color: var(--text);
            outline: none;
            transition: all 0.2s;
            background: var(--bg);
            appearance: none;
        }

        .form-group select:focus,
        .form-group input[type="date"]:focus {
            border-color: var(--primary);
            background: white;
            box-shadow: 0 0 0 3px rgba(108,99,255,0.1);
        }

        .btn-search {
            background: linear-gradient(135deg, var(--primary), var(--primary-dark));
            color: white;
            border: none;
            padding: 14px 32px;
            border-radius: 12px;
            font-size: 16px;
            font-weight: 700;
            cursor: pointer;
            transition: all 0.3s;
            display: flex;
            align-items: center;
            gap: 8px;
            height: 52px;
            white-space: nowrap;
        }

        .btn-search:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(108,99,255,0.4);
        }

        /* ── Popular Routes ── */
        .section {
            padding: 80px 60px;
            max-width: 1200px;
            margin: 0 auto;
        }

        .section-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 40px;
        }

        .section-title {
            font-size: 32px;
            font-weight: 800;
            color: var(--dark);
        }

        .section-title span {
            color: var(--primary);
        }

        .section-subtitle {
            font-size: 15px;
            color: var(--text-light);
            margin-top: 6px;
        }

        .pill {
            display: inline-flex;
            align-items: center;
            gap: 8px;
            padding: 8px 14px;
            border-radius: 999px;
            background: #fff1f2;
            color: #be123c;
            border: 1px solid #fecdd3;
            font-size: 12px;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.6px;
        }

        .routes-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 20px;
        }

        .route-card {
            background: linear-gradient(180deg, #ffffff, #f8fbff);
            border-radius: 16px;
            padding: 24px;
            box-shadow: var(--shadow);
            cursor: pointer;
            transition: all 0.3s;
            border: 1px solid var(--border);
            position: relative;
            overflow: hidden;
            display: block;
            text-decoration: none;
            color: inherit;
        }

        .route-card::before {
            content: '';
            position: absolute;
            top: 0;
            left: 0;
            right: 0;
            height: 4px;
            background: linear-gradient(90deg, var(--primary), var(--secondary));
        }

        .route-card:hover {
            transform: translateY(-4px);
            border-color: var(--primary);
            box-shadow: var(--shadow-lg);
        }

        .route-cities {
            font-size: 18px;
            font-weight: 700;
            color: var(--dark);
            margin-bottom: 8px;
        }

        .route-info {
            font-size: 13px;
            color: var(--text-light);
            margin-bottom: 16px;
        }

        .route-price {
            font-size: 20px;
            font-weight: 800;
            color: var(--primary);
        }

        .route-price span {
            font-size: 13px;
            font-weight: 400;
            color: var(--text-light);
        }

        /* ── Features ── */
        .features-section {
            background: linear-gradient(135deg, var(--dark), var(--darker));
            padding: 80px 60px;
        }

        .features-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 24px;
            max-width: 1200px;
            margin: 0 auto;
        }

        .feature-card {
            text-align: center;
            padding: 32px 20px;
        }

        .feature-icon {
            width: 70px;
            height: 70px;
            border-radius: 20px;
            background: rgba(37,99,235,0.16);
            display: flex;
            align-items: center;
            justify-content: center;
            margin: 0 auto 20px;
            font-size: 28px;
            color: var(--primary);
        }

        .feature-card h3 {
            font-size: 17px;
            font-weight: 700;
            color: white;
            margin-bottom: 10px;
        }

        .feature-card p {
            font-size: 14px;
            color: rgba(255,255,255,0.6);
            line-height: 1.6;
        }

        /* ── Offers ── */
        .offers-grid {
            display: grid;
            grid-template-columns: repeat(2, 1fr);
            gap: 24px;
        }

        .offer-card {
            border-radius: 20px;
            padding: 32px;
            display: flex;
            align-items: center;
            gap: 24px;
            cursor: pointer;
            transition: transform 0.3s;
        }

        .offer-card:hover { transform: translateY(-3px); }

        .offer-card.purple {
            background: linear-gradient(135deg, #2563eb, #7c3aed);
        }

        .offer-card.pink {
            background: linear-gradient(135deg, #f97316, #db2777);
        }

        .operators-grid {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 18px;
        }

        .operator-card {
            background: linear-gradient(180deg, #ffffff, #f8fbff);
            border-radius: 14px;
            padding: 18px;
            box-shadow: var(--shadow);
            border: 1px solid var(--border);
            transition: all 0.2s;
        }

        .operator-card:hover {
            transform: translateY(-2px);
            box-shadow: var(--shadow-lg);
        }

        .operator-name {
            font-size: 16px;
            font-weight: 700;
            color: var(--dark);
        }

        .operator-meta {
            font-size: 13px;
            color: var(--text-light);
            margin-top: 6px;
            line-height: 1.6;
        }

        .operator-rating {
            margin-top: 10px;
            display: inline-flex;
            gap: 5px;
            align-items: center;
            padding: 4px 10px;
            border-radius: 999px;
            background: #fffbeb;
            color: #92400e;
            font-size: 12px;
            font-weight: 700;
        }

        .trust-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 18px;
        }

        .trust-card {
            background: linear-gradient(180deg, #ffffff, #f7faff);
            border-radius: 14px;
            padding: 22px;
            box-shadow: var(--shadow);
            border: 1px solid var(--border);
        }

        .trust-card h4 {
            font-size: 17px;
            color: var(--dark);
            margin-bottom: 8px;
        }

        .trust-card p {
            font-size: 14px;
            color: var(--text-light);
            line-height: 1.7;
        }

        .app-banner {
            margin: 20px 0 0;
            border-radius: 24px;
            background:
                radial-gradient(circle at top right, rgba(255,255,255,0.45), rgba(255,255,255,0)),
                linear-gradient(125deg, #2563eb 0%, #7c3aed 46%, #db2777 100%);
            color: #ffffff;
            padding: 36px;
            display: grid;
            grid-template-columns: 2fr 1fr;
            gap: 20px;
            align-items: center;
            box-shadow: var(--shadow-lg);
            border: 1px solid rgba(255,255,255,0.28);
        }

        .app-banner h3 {
            font-size: 30px;
            line-height: 1.3;
            margin-bottom: 10px;
        }

        .app-banner p {
            color: rgba(255,255,255,0.82);
            line-height: 1.7;
            font-size: 15px;
            margin-bottom: 18px;
        }

        .store-buttons {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
        }

        .store-btn {
            border: 1px solid rgba(255,255,255,0.38);
            color: white;
            text-decoration: none;
            font-size: 13px;
            padding: 10px 14px;
            border-radius: 10px;
            display: inline-flex;
            gap: 8px;
            align-items: center;
            font-weight: 600;
            background: rgba(255,255,255,0.12);
        }

        .app-stats {
            background: rgba(255,255,255,0.16);
            border: 1px solid rgba(255,255,255,0.30);
            border-radius: 16px;
            padding: 18px;
        }

        .app-stats div {
            font-size: 14px;
            color: rgba(255,255,255,0.88);
            margin-bottom: 10px;
        }

        .faq-wrap {
            background: linear-gradient(180deg, #ffffff, #f8fbff);
            border-radius: 16px;
            box-shadow: var(--shadow);
            border: 1px solid var(--border);
            overflow: hidden;
        }

        .faq-item {
            padding: 18px 22px;
            border-bottom: 1px solid var(--border);
        }

        .faq-item:last-child { border-bottom: none; }

        .faq-q {
            font-size: 16px;
            color: var(--dark);
            font-weight: 700;
            margin-bottom: 8px;
        }

        .faq-a {
            color: var(--text-light);
            font-size: 14px;
            line-height: 1.7;
        }

        .offer-icon {
            font-size: 50px;
            flex-shrink: 0;
        }

        .offer-content h3 {
            font-size: 22px;
            font-weight: 800;
            color: white;
            margin-bottom: 6px;
        }

        .offer-content p {
            font-size: 14px;
            color: rgba(255,255,255,0.85);
            margin-bottom: 16px;
        }

        .offer-code {
            background: rgba(255,255,255,0.2);
            border: 2px dashed rgba(255,255,255,0.5);
            border-radius: 8px;
            padding: 8px 16px;
            display: inline-block;
            color: white;
            font-weight: 700;
            font-size: 16px;
            letter-spacing: 2px;
        }

        /* ── Alert ── */
        .alert {
            max-width: 800px;
            margin: 20px auto;
            padding: 16px 20px;
            border-radius: 12px;
            font-size: 15px;
            font-weight: 500;
            display: flex;
            align-items: center;
            gap: 12px;
        }

        .alert-success {
            background: linear-gradient(135deg, #ecfdf5, #d1fae5);
            color: #065f46;
            border-left: 4px solid #10b981;
        }

        .alert-error {
            background: linear-gradient(135deg, #fef2f2, #fee2e2);
            color: #991b1b;
            border-left: 4px solid #ef4444;
        }

        /* ── Footer ── */
        .footer {
            background: var(--dark);
            color: rgba(255,255,255,0.5);
            text-align: center;
            padding: 30px;
            font-size: 14px;
        }

        .footer strong { color: var(--primary); }
    </style>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/premium-dark.css?v=4"/>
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
                    <i class="fas fa-user"></i> ${sessionScope.userName}</a>
                <a href="${pageContext.request.contextPath}/UserServlet?action=logout"
                   class="btn-nav-primary">
                    <i class="fas fa-sign-out-alt"></i> Logout</a>
            </c:when>
            <c:otherwise>
                <a href="${pageContext.request.contextPath}/pages/login.jsp"
                   class="btn-nav-outline">
                    <i class="fas fa-sign-in-alt"></i> Login</a>
                <a href="${pageContext.request.contextPath}/pages/register.jsp"
                   class="btn-nav-primary">
                    <i class="fas fa-user-plus"></i> Register</a>
            </c:otherwise>
        </c:choose>
    </div>
</nav>

<!-- Hero Section -->
<div class="hero">
    <div class="hero-content">
        <div class="hero-badge">
            <i class="fas fa-shield-alt"></i>
            Verified operators | Live tracking | Instant support
        </div>
        <h1>Your next trip,<br/>booked in <span>60 seconds</span></h1>
        <p>Compare reliable operators, lock the best fare, and reserve your preferred seat instantly.
           Fast booking, transparent pricing, and support that stays with you until boarding.</p>
        <div class="hero-actions">
            <a href="#search" class="hero-btn hero-btn-primary">
                <i class="fas fa-search"></i> Search Buses
            </a>
            <a href="${pageContext.request.contextPath}/BookingServlet?action=myBookings" class="hero-btn hero-btn-outline">
                <i class="fas fa-ticket-alt"></i> Manage Bookings
            </a>
        </div>
        <div class="hero-highlights">
            <div class="hero-chip"><strong>2M+</strong> monthly passengers</div>
            <div class="hero-chip"><strong>4.6/5</strong> average trip rating</div>
            <div class="hero-chip"><strong>24x7</strong> multilingual support</div>
        </div>
        <div class="hero-social-proof">
            <div class="hero-avatars">
                <span>A</span><span>R</span><span>K</span><span>S</span>
            </div>
            <div>12,000+ travelers booked in the last 24 hours</div>
        </div>
    </div>
    <div class="hero-visual">
        <div class="hero-panel">
            <div class="hero-panel-top">
                <h4>Popular departures today</h4>
                <p>Real-time availability on top routes</p>
            </div>
            <div class="hero-route">
                <div class="hero-route-head">
                    <div class="hero-route-name">Bangalore to Chennai</div>
                    <div class="hero-route-price">From ₹499</div>
                </div>
                <div class="hero-route-meta">
                    <span><i class="fas fa-clock"></i> 6h 15m</span>
                    <span><i class="fas fa-bus"></i> 32 buses</span>
                    <span><i class="fas fa-chair"></i> 11 seats left</span>
                </div>
            </div>
            <div class="hero-route">
                <div class="hero-route-head">
                    <div class="hero-route-name">Hyderabad to Vijayawada</div>
                    <div class="hero-route-price">From ₹420</div>
                </div>
                <div class="hero-route-meta">
                    <span><i class="fas fa-clock"></i> 5h 45m</span>
                    <span><i class="fas fa-bus"></i> 21 buses</span>
                    <span><i class="fas fa-chair"></i> 18 seats left</span>
                </div>
            </div>
            <div class="hero-route">
                <div class="hero-route-head">
                    <div class="hero-route-name">Mumbai to Pune</div>
                    <div class="hero-route-price">From ₹350</div>
                </div>
                <div class="hero-route-meta">
                    <span><i class="fas fa-clock"></i> 3h 20m</span>
                    <span><i class="fas fa-bus"></i> 40 buses</span>
                    <span><i class="fas fa-chair"></i> 26 seats left</span>
                </div>
            </div>
            <div class="hero-panel-footer">
                <i class="fas fa-check-circle"></i> Free cancellations on selected operators
            </div>
        </div>
    </div>
</div>

<!-- Search Section -->
<div class="search-section" id="search">
    <div class="search-card">
        <div class="search-tabs">
            <button class="search-tab active" type="button" id="oneWayTab">
                <i class="fas fa-bus"></i> One Way
            </button>
            <button class="search-tab" type="button" id="roundTripTab">
                <i class="fas fa-exchange-alt"></i> Round Trip
            </button>
        </div>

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

        <form action="${pageContext.request.contextPath}/ScheduleServlet"
              method="post" class="search-form" id="searchForm">
            <input type="hidden" name="action" value="search"/>
            <input type="hidden" name="tripType" value="oneway" id="tripTypeInput"/>

            <div class="form-group">
                <label><i class="fas fa-map-marker-alt"></i> From</label>
                <select name="source" required id="sourceSelect">
                    <option value="">Select City</option>
                    <c:forEach var="src" items="${sourceList}">
                        <option value="${src}" ${param.source == src ? 'selected="selected"' : ''}>${src}</option>
                    </c:forEach>
                </select>
            </div>

            <div class="form-group">
                <label><i class="fas fa-map-marker-alt"></i> To</label>
                <select name="destination" required id="destinationSelect">
                    <option value="">Select City</option>
                    <c:forEach var="dest" items="${destinationList}">
                        <option value="${dest}" ${param.destination == dest ? 'selected="selected"' : ''}>${dest}</option>
                    </c:forEach>
                </select>
            </div>

            <div class="form-group">
                <label><i class="fas fa-calendar"></i> Travel Date</label>
                <input type="date" name="travelDate" required id="travelDateInput"
                       value="${param.travelDate}"
                       min="<%= java.time.LocalDate.now() %>"/>
            </div>

            <div class="form-group hidden" id="returnDateGroup">
                <label><i class="fas fa-calendar-check"></i> Return Date</label>
                <input type="date" name="returnDate" id="returnDateInput"
                       value="${param.returnDate}"
                       min="<%= java.time.LocalDate.now() %>"/>
            </div>

            <button type="submit" class="btn-search" id="searchBtn">
                <i class="fas fa-search"></i> Search Buses
            </button>
        </form>
    </div>
</div>

<script>
// Robust prefill for Modify Search (works even if option rendering differs)
(function prefillSearchFromQuery(){
    try {
        const params = new URLSearchParams(window.location.search);
        const source = params.get('source');
        const dest = params.get('destination');
        const date = params.get('travelDate');
        const sourceEl = document.getElementById('sourceSelect');
        const destEl = document.getElementById('destinationSelect');
        const dateEl = document.getElementById('travelDateInput');
        if (source && sourceEl) sourceEl.value = source;
        if (dest && destEl) destEl.value = dest;
        if (date && dateEl) dateEl.value = date;
    } catch (e) { /* ignore */ }
})();

(function setupTripTypeTabs() {
    const oneWayTab = document.getElementById('oneWayTab');
    const roundTripTab = document.getElementById('roundTripTab');
    const returnDateGroup = document.getElementById('returnDateGroup');
    const returnDateInput = document.getElementById('returnDateInput');
    const travelDateInput = document.getElementById('travelDateInput');
    const tripTypeInput = document.getElementById('tripTypeInput');
    const searchBtn = document.getElementById('searchBtn');
    const searchForm = document.getElementById('searchForm');

    if (!oneWayTab || !roundTripTab || !returnDateGroup || !returnDateInput || !tripTypeInput || !searchBtn || !searchForm) {
        return;
    }

    function setTripType(type) {
        const isRoundTrip = type === 'roundtrip';
        oneWayTab.classList.toggle('active', !isRoundTrip);
        roundTripTab.classList.toggle('active', isRoundTrip);
        returnDateGroup.classList.toggle('hidden', !isRoundTrip);
        searchForm.classList.toggle('round-trip', isRoundTrip);
        returnDateInput.required = isRoundTrip;
        tripTypeInput.value = type;
        searchBtn.innerHTML = isRoundTrip
            ? '<i class="fas fa-search"></i> Search Round Trip'
            : '<i class="fas fa-search"></i> Search Buses';
    }

    oneWayTab.addEventListener('click', () => setTripType('oneway'));
    roundTripTab.addEventListener('click', () => setTripType('roundtrip'));

    travelDateInput.addEventListener('change', function () {
        if (travelDateInput.value) {
            returnDateInput.min = travelDateInput.value;
            if (returnDateInput.value && returnDateInput.value < travelDateInput.value) {
                returnDateInput.value = travelDateInput.value;
            }
        }
    });

    searchForm.addEventListener('submit', function (e) {
        if (tripTypeInput.value === 'roundtrip') {
            const onward = travelDateInput.value;
            const ret = returnDateInput.value;
            if (!ret) {
                e.preventDefault();
                alert('Please select a return date for round trip.');
                return;
            }
            if (onward && ret < onward) {
                e.preventDefault();
                alert('Return date cannot be before travel date.');
            }
        }
    });

    const params = new URLSearchParams(window.location.search);
    const hasReturnDate = !!params.get('returnDate');
    setTripType(hasReturnDate ? 'roundtrip' : 'oneway');
})();
</script>

<!-- Popular Routes -->
<div style="padding: 80px 60px; max-width:1200px; margin:0 auto;">
    <div class="section-header">
        <div>
            <div class="section-title">Popular <span>Routes</span></div>
            <div class="section-subtitle">
                Most booked routes across India
            </div>
        </div>
        <div class="pill"><i class="fas fa-fire"></i> Trending This Week</div>
    </div>
    <div class="routes-grid">
        <a class="route-card"
           href="${pageContext.request.contextPath}/ScheduleServlet?action=search&source=Bangalore&destination=Chennai&travelDate=<%= java.time.LocalDate.now() %>">
            <div class="route-cities">
                <i class="fas fa-route" style="color:var(--primary)"></i>
                Bangalore → Chennai
            </div>
            <div class="route-info">
                <i class="fas fa-clock"></i> 6 hrs &nbsp;
                <i class="fas fa-bus"></i> 12 buses
            </div>
            <div class="route-price">₹450 <span>onwards</span></div>
        </a>
        <a class="route-card"
           href="${pageContext.request.contextPath}/ScheduleServlet?action=search&source=Mumbai&destination=Pune&travelDate=<%= java.time.LocalDate.now() %>">
            <div class="route-cities">
                <i class="fas fa-route" style="color:var(--primary)"></i>
                Mumbai → Pune
            </div>
            <div class="route-info">
                <i class="fas fa-clock"></i> 3 hrs &nbsp;
                <i class="fas fa-bus"></i> 20 buses
            </div>
            <div class="route-price">₹300 <span>onwards</span></div>
        </a>
        <a class="route-card"
           href="${pageContext.request.contextPath}/ScheduleServlet?action=search&source=Delhi&destination=Agra&travelDate=<%= java.time.LocalDate.now() %>">
            <div class="route-cities">
                <i class="fas fa-route" style="color:var(--primary)"></i>
                Delhi → Agra
            </div>
            <div class="route-info">
                <i class="fas fa-clock"></i> 4 hrs &nbsp;
                <i class="fas fa-bus"></i> 8 buses
            </div>
            <div class="route-price">₹400 <span>onwards</span></div>
        </a>
        <a class="route-card"
           href="${pageContext.request.contextPath}/ScheduleServlet?action=search&source=Hyderabad&destination=Bangalore&travelDate=<%= java.time.LocalDate.now() %>">
            <div class="route-cities">
                <i class="fas fa-route" style="color:var(--primary)"></i>
                Hyderabad → Bangalore
            </div>
            <div class="route-info">
                <i class="fas fa-clock"></i> 9 hrs &nbsp;
                <i class="fas fa-bus"></i> 15 buses
            </div>
            <div class="route-price">₹700 <span>onwards</span></div>
        </a>
    </div>
</div>

<!-- Offers Section -->
<div style="padding: 0 60px 80px; max-width:1200px; margin:0 auto;">
    <div class="section-header">
        <div>
            <div class="section-title">
                Exclusive <span>Offers</span>
            </div>
            <div class="section-subtitle">
                Save big on your next journey
            </div>
        </div>
    </div>
    <div class="offers-grid">
        <div class="offer-card purple">
            <div class="offer-icon">🎉</div>
            <div class="offer-content">
                <h3>First Booking Offer</h3>
                <p>Get 50% off on your first bus booking!
                   Maximum discount of Rs.200</p>
                <div class="offer-code">FIRST50</div>
            </div>
        </div>
        <div class="offer-card pink">
            <div class="offer-icon">⚡</div>
            <div class="offer-content">
                <h3>Weekend Special</h3>
                <p>Save 30% on all weekend bookings.
                   Valid on select routes only.</p>
                <div class="offer-code">MONSOON30</div>
            </div>
        </div>
    </div>
</div>

<!-- Popular Operators -->
<div class="section" style="padding-top:0;">
    <div class="section-header">
        <div>
            <div class="section-title">Popular <span>Bus Operators</span></div>
            <div class="section-subtitle">
                Trusted partners with top ratings and on-time departures
            </div>
        </div>
    </div>
    <div class="operators-grid">
        <div class="operator-card">
            <div class="operator-name">VRL Travels</div>
            <div class="operator-meta">420+ routes<br/>Live tracking enabled</div>
            <div class="operator-rating"><i class="fas fa-star"></i> 4.5</div>
        </div>
        <div class="operator-card">
            <div class="operator-name">SRS Travels</div>
            <div class="operator-meta">300+ routes<br/>Premium sleeper coaches</div>
            <div class="operator-rating"><i class="fas fa-star"></i> 4.3</div>
        </div>
        <div class="operator-card">
            <div class="operator-name">Orange Travels</div>
            <div class="operator-meta">180+ routes<br/>GPS and refresh stop alerts</div>
            <div class="operator-rating"><i class="fas fa-star"></i> 4.4</div>
        </div>
        <div class="operator-card">
            <div class="operator-name">Kallada Travels</div>
            <div class="operator-meta">250+ routes<br/>Boarding assistance support</div>
            <div class="operator-rating"><i class="fas fa-star"></i> 4.2</div>
        </div>
    </div>
</div>

<!-- Features -->
<div class="features-section">
    <div style="text-align:center;margin-bottom:50px;">
        <div style="font-size:32px;font-weight:800;color:white;">
            Why <span style="color:var(--primary)">BusBook?</span>
        </div>
        <div style="font-size:15px;color:rgba(255,255,255,0.6);margin-top:8px;">
            Everything you need for a perfect journey
        </div>
    </div>
    <div class="features-grid">
        <div class="feature-card">
            <div class="feature-icon">
                <i class="fas fa-bolt"></i>
            </div>
            <h3>Instant Booking</h3>
            <p>Book your ticket in under 2 minutes
               with our streamlined process</p>
        </div>
        <div class="feature-card">
            <div class="feature-icon">
                <i class="fas fa-chair"></i>
            </div>
            <h3>Seat Selection</h3>
            <p>Choose your preferred seat from
               our interactive seat map</p>
        </div>
        <div class="feature-card">
            <div class="feature-icon">
                <i class="fas fa-shield-alt"></i>
            </div>
            <h3>Secure Payment</h3>
            <p>Multiple payment options with
               bank-grade security</p>
        </div>
        <div class="feature-card">
            <div class="feature-icon">
                <i class="fas fa-undo"></i>
            </div>
            <h3>Easy Cancellation</h3>
            <p>Cancel anytime with instant
               90% refund to your account</p>
        </div>
    </div>
</div>

<!-- Safety, Benefits, Support -->
<div class="section">
    <div class="section-header">
        <div>
            <div class="section-title">Travel With <span>Confidence</span></div>
            <div class="section-subtitle">
                Real-world booking features that help every journey
            </div>
        </div>
    </div>
    <div class="trust-grid">
        <div class="trust-card">
            <h4><i class="fas fa-shield-check" style="color:var(--accent)"></i> Safety First</h4>
            <p>Verified operators, emergency support details, and trip contact information shown before you board.</p>
        </div>
        <div class="trust-card">
            <h4><i class="fas fa-location-arrow" style="color:var(--secondary)"></i> Live Bus Tracking</h4>
            <p>Track your bus in real-time on selected routes and get boarding reminders directly on your phone.</p>
        </div>
        <div class="trust-card">
            <h4><i class="fas fa-headset" style="color:var(--primary)"></i> 24x7 Support</h4>
            <p>Need help with seat issues, cancellations, or delays? Our support team stays available round the clock.</p>
        </div>
    </div>
    <div class="app-banner">
        <div>
            <h3>Book faster on the BusBook App</h3>
            <p>Get app-only discounts, one-tap rebooking, ticket download, and instant notifications for boarding and delays.</p>
            <div class="store-buttons">
                <a href="#" class="store-btn"><i class="fab fa-google-play"></i> Google Play</a>
                <a href="#" class="store-btn"><i class="fab fa-apple"></i> App Store</a>
                <a href="#" class="store-btn"><i class="fas fa-link"></i> Get App Link</a>
            </div>
        </div>
        <div class="app-stats">
            <div><strong>10M+</strong> app downloads</div>
            <div><strong>4.6/5</strong> average app rating</div>
            <div><strong>1.2M</strong> monthly bookings</div>
        </div>
    </div>
</div>

<!-- FAQs -->
<div class="section" style="padding-top:0;">
    <div class="section-header">
        <div>
            <div class="section-title">Frequently Asked <span>Questions</span></div>
            <div class="section-subtitle">
                Quick answers for common booking questions
            </div>
        </div>
    </div>
    <div class="faq-wrap">
        <div class="faq-item">
            <div class="faq-q">How do I cancel a ticket and get refund?</div>
            <div class="faq-a">Go to My Bookings, choose your ticket, and click Cancel. Refund timeline depends on operator policy and payment mode.</div>
        </div>
        <div class="faq-item">
            <div class="faq-q">Can I choose my seat before payment?</div>
            <div class="faq-a">Yes. Seat map is shown before checkout so you can select preferred seats based on availability.</div>
        </div>
        <div class="faq-item">
            <div class="faq-q">Do you support offers and coupon codes?</div>
            <div class="faq-a">Yes, apply eligible coupons on the payment page. Discount is auto-calculated with fare rules and limits.</div>
        </div>
        <div class="faq-item">
            <div class="faq-q">When should I reach the boarding point?</div>
            <div class="faq-a">We recommend arriving at least 15-20 minutes before departure for smooth boarding.</div>
        </div>
    </div>
</div>

<!-- Footer -->
<div class="footer">
    <p>© 2024 <strong>BusBook</strong>. All rights reserved. |
       Made with ❤️ for smart travelers</p>
</div>

</body>
</html>