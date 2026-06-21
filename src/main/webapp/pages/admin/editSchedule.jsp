<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Edit Schedule — BusBook Admin</title>
    <style>
        * { margin:0; padding:0; box-sizing:border-box;
            font-family:'Segoe UI',Tahoma,Geneva,Verdana,sans-serif; }
        body { background:#f0f2f5; min-height:100vh; display:flex; }
        .sidebar { width:240px; background:linear-gradient(180deg,#1a1a2e,#16213e);
            min-height:100vh; padding:24px 0; position:fixed; top:0; left:0; }
        .sidebar-logo { color:white; font-size:22px; font-weight:700;
            padding:0 24px 24px;
            border-bottom:1px solid rgba(255,255,255,0.1); margin-bottom:16px; }
        .sidebar-logo span { color:#ffd600; }
        .sidebar-menu a { display:flex; align-items:center; gap:12px;
            color:rgba(255,255,255,0.7); text-decoration:none;
            padding:12px 24px; font-size:14px; font-weight:500; }
        .sidebar-menu a:hover, .sidebar-menu a.active {
            background:rgba(255,255,255,0.1); color:white;
            border-left:3px solid #ffd600; }
        .sidebar-footer { position:absolute; bottom:20px;
            width:100%; padding:0 24px; }
        .btn-logout-admin { display:block; background:rgba(255,255,255,0.1);
            color:white; text-decoration:none; padding:10px 16px;
            border-radius:8px; font-size:14px; font-weight:600; text-align:center; }
        .main-content { margin-left:240px; flex:1; padding:30px; }
        .top-bar { display:flex; justify-content:space-between;
            align-items:center; margin-bottom:24px; }
        .top-bar h1 { font-size:24px; color:#1a1a1a; font-weight:700; }
        .btn-back { background:white; color:#1a73e8; border:2px solid #1a73e8;
            padding:10px 22px; border-radius:8px; text-decoration:none;
            font-weight:600; font-size:14px; }
        .form-card { background:white; border-radius:12px; padding:32px;
            box-shadow:0 2px 12px rgba(0,0,0,0.08); max-width:700px; }
        .form-card h3 { font-size:18px; color:#1a73e8; margin-bottom:24px;
            padding-bottom:12px; border-bottom:2px solid #f0f2f5; }
        .form-group { margin-bottom:20px; }
        .form-group label { display:block; font-size:13px; font-weight:600;
            color:#555; margin-bottom:6px; }
        .form-group input, .form-group select { width:100%; padding:12px 14px;
            border:2px solid #e0e0e0; border-radius:8px;
            font-size:15px; color:#333; outline:none; }
        .form-group input:focus, .form-group select:focus { border-color:#1a73e8; }
        .form-row { display:grid; grid-template-columns:1fr 1fr; gap:16px; }
        .btn-submit { background:#1a73e8; color:white; border:none;
            padding:13px 32px; border-radius:8px;
            font-size:15px; font-weight:600; cursor:pointer; }
        .btn-submit:hover { background:#1557b0; }
    </style>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/premium-dark.css"/>
    <script src="${pageContext.request.contextPath}/assets/js/theme-toggle.js" defer></script>
</head>
<body>
<div class="sidebar">
    <div class="sidebar-logo">Bus<span>Book</span> Admin</div>
    <div class="sidebar-menu">
        <a href="${pageContext.request.contextPath}/AdminServlet?action=dashboard"><span>📊</span> Dashboard</a>
        <a href="${pageContext.request.contextPath}/BusServlet?action=list"><span>🚌</span> Manage Buses</a>
        <a href="${pageContext.request.contextPath}/RouteServlet?action=list"><span>🗺️</span> Manage Routes</a>
        <a href="${pageContext.request.contextPath}/ScheduleServlet?action=list" class="active"><span>📅</span> Manage Schedules</a>
        <a href="${pageContext.request.contextPath}/AdminServlet?action=viewBookings"><span>📋</span> View Bookings</a>
        <a href="${pageContext.request.contextPath}/AdminServlet?action=viewUsers"><span>👥</span> Manage Users</a>
    </div>
    <div class="sidebar-footer">
        <a href="${pageContext.request.contextPath}/AdminServlet?action=logout" class="btn-logout-admin">🚪 Logout</a>
    </div>
</div>
<div class="main-content">
    <div class="top-bar">
        <h1>✏️ Edit Schedule</h1>
        <a href="${pageContext.request.contextPath}/ScheduleServlet?action=list" class="btn-back">← Back</a>
    </div>
    <div class="form-card">
        <h3>✏️ Edit Schedule Information</h3>
        <form action="${pageContext.request.contextPath}/ScheduleServlet" method="post">
            <input type="hidden" name="action" value="update"/>
            <input type="hidden" name="scheduleId" value="${schedule.scheduleId}"/>
            <div class="form-row">
                <div class="form-group">
                    <label>Select Bus</label>
                    <select name="busId" required>
                        <c:forEach var="bus" items="${busList}">
                            <option value="${bus.busId}"
                                ${bus.busId == schedule.busId ? 'selected' : ''}>
                                ${bus.busName} (${bus.busNumber})
                            </option>
                        </c:forEach>
                    </select>
                </div>
                <div class="form-group">
                    <label>Select Route</label>
                    <select name="routeId" required>
                        <c:forEach var="route" items="${routeList}">
                            <option value="${route.routeId}"
                                ${route.routeId == schedule.routeId ? 'selected' : ''}>
                                ${route.source} → ${route.destination}
                            </option>
                        </c:forEach>
                    </select>
                </div>
            </div>
            <div class="form-row">
                <div class="form-group">
                    <label>Travel Date</label>
                    <input type="date" name="travelDate"
                           value="${schedule.travelDate}" required/>
                </div>
                <div class="form-group">
                    <label>Fare Per Seat (₹)</label>
                    <input type="number" name="fare"
                           value="${schedule.fare}" min="1" step="0.01" required/>
                </div>
            </div>
            <div class="form-row">
                <div class="form-group">
                    <label>Departure Time</label>
                    <input type="time" name="departureTime"
                           value="${schedule.departureTime}" required/>
                </div>
                <div class="form-group">
                    <label>Arrival Time</label>
                    <input type="time" name="arrivalTime"
                           value="${schedule.arrivalTime}" required/>
                </div>
            </div>
            <div class="form-group">
                <label>Available Seats</label>
                <input type="number" name="availableSeats"
                       value="${schedule.availableSeats}" min="0" required/>
            </div>
            <button type="submit" class="btn-submit">💾 Update Schedule</button>
        </form>
    </div>
</div>
</body>
</html>