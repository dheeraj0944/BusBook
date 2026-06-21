<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Manage Schedules — BusBook Admin</title>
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
        .btn-add { background:#1a73e8; color:white; padding:10px 22px;
            border-radius:8px; text-decoration:none; font-weight:600; font-size:14px; }
        .alert { padding:12px 16px; border-radius:8px; font-size:14px;
            font-weight:500; margin-bottom:20px; }
        .alert-success { background:#e8f5e9; color:#2e7d32;
            border-left:4px solid #2e7d32; }
        .alert-error { background:#ffebee; color:#c62828;
            border-left:4px solid #c62828; }
        .table-card { background:white; border-radius:12px;
            box-shadow:0 2px 12px rgba(0,0,0,0.08); overflow:hidden; }
        table { width:100%; border-collapse:collapse; }
        th { background:#f0f2f5; padding:12px 16px; text-align:left;
            font-size:12px; font-weight:600; color:#555; text-transform:uppercase; }
        td { padding:12px 16px; font-size:13px; color:#333;
            border-bottom:1px solid #f0f2f5; }
        tr:last-child td { border-bottom:none; }
        tr:hover td { background:#fafafa; }
        .btn-edit { background:#1a73e8; color:white; padding:5px 12px;
            border-radius:6px; text-decoration:none;
            font-size:12px; font-weight:600; margin-right:4px; }
        .btn-delete { background:#c62828; color:white; padding:5px 12px;
            border-radius:6px; border:none; cursor:pointer;
            font-size:12px; font-weight:600; }
    </style>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/premium-dark.css?v=3"/>
    <script src="${pageContext.request.contextPath}/assets/js/theme-toggle.js?v=3" defer></script>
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
        <h1>📅 Manage Schedules</h1>
        <a href="${pageContext.request.contextPath}/ScheduleServlet?action=showAdd" class="btn-add">+ Add Schedule</a>
    </div>
    <c:if test="${not empty successMessage}">
        <div class="alert alert-success">${successMessage}</div>
    </c:if>
    <c:if test="${not empty errorMessage}">
        <div class="alert alert-error">${errorMessage}</div>
    </c:if>
    <div class="table-card">
        <table>
            <thead>
                <tr>
                    <th>#</th><th>Bus</th><th>Route</th>
                    <th>Date</th><th>Departure</th>
                    <th>Arrival</th><th>Fare</th>
                    <th>Seats</th><th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="s" items="${scheduleList}" varStatus="st">
                    <tr>
                        <td>${st.index+1}</td>
                        <td><strong>${s.busName}</strong><br/>
                            <span style="font-size:11px;color:#888;">
                                ${s.busNumber}</span></td>
                        <td>${s.source} → ${s.destination}</td>
                        <td>${s.travelDate}</td>
                        <td>${s.departureTime}</td>
                        <td>${s.arrivalTime}</td>
                        <td>₹${s.fare}</td>
                        <td>${s.availableSeats}</td>
                        <td>
                            <a href="${pageContext.request.contextPath}/ScheduleServlet?action=showEdit&scheduleId=${s.scheduleId}"
                               class="btn-edit">Edit</a>
                            <a href="${pageContext.request.contextPath}/ScheduleServlet?action=delete&scheduleId=${s.scheduleId}"
                               class="btn-delete"
                               onclick="return confirm('Delete this schedule?')">
                               Delete</a>
                        </td>
                    </tr>
                </c:forEach>
                <c:if test="${empty scheduleList}">
                    <tr><td colspan="9"
                        style="text-align:center;padding:40px;color:#888;">
                        No schedules found. Add your first schedule!</td></tr>
                </c:if>
            </tbody>
        </table>
    </div>
</div>
</body>
</html>