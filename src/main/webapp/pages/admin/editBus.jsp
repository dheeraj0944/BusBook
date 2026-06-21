<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Edit Bus — BusBook Admin</title>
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
            box-shadow:0 2px 12px rgba(0,0,0,0.08); max-width:600px; }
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
        <a href="${pageContext.request.contextPath}/BusServlet?action=list" class="active"><span>🚌</span> Manage Buses</a>
        <a href="${pageContext.request.contextPath}/RouteServlet?action=list"><span>🗺️</span> Manage Routes</a>
        <a href="${pageContext.request.contextPath}/ScheduleServlet?action=list"><span>📅</span> Manage Schedules</a>
        <a href="${pageContext.request.contextPath}/AdminServlet?action=viewBookings"><span>📋</span> View Bookings</a>
        <a href="${pageContext.request.contextPath}/AdminServlet?action=viewUsers"><span>👥</span> Manage Users</a>
    </div>
    <div class="sidebar-footer">
        <a href="${pageContext.request.contextPath}/AdminServlet?action=logout" class="btn-logout-admin">🚪 Logout</a>
    </div>
</div>
<div class="main-content">
    <div class="top-bar">
        <h1>✏️ Edit Bus</h1>
        <a href="${pageContext.request.contextPath}/BusServlet?action=list" class="btn-back">← Back to Buses</a>
    </div>
    <div class="form-card">
        <h3>✏️ Edit Bus Information</h3>
        <form action="${pageContext.request.contextPath}/BusServlet" method="post">
            <input type="hidden" name="action" value="update"/>
            <input type="hidden" name="busId" value="${bus.busId}"/>
            <div class="form-row">
                <div class="form-group">
                    <label>Bus Name</label>
                    <input type="text" name="busName"
                           value="${bus.busName}" required/>
                </div>
                <div class="form-group">
                    <label>Bus Number</label>
                    <input type="text" name="busNumber"
                           value="${bus.busNumber}" required/>
                </div>
            </div>
            <div class="form-row">
                <div class="form-group">
                    <label>Bus Type</label>
                    <select name="busType" required>
                        <option value="AC" ${bus.busType=='AC'?'selected':''}>AC</option>
                        <option value="Non-AC" ${bus.busType=='Non-AC'?'selected':''}>Non-AC</option>
                        <option value="Sleeper" ${bus.busType=='Sleeper'?'selected':''}>Sleeper</option>
                        <option value="Semi-Sleeper" ${bus.busType=='Semi-Sleeper'?'selected':''}>Semi-Sleeper</option>
                    </select>
                </div>
                <div class="form-group">
                    <label>Total Seats</label>
                    <input type="number" name="totalSeats"
                           value="${bus.totalSeats}" min="1" max="60" required/>
                </div>
            </div>
            <button type="submit" class="btn-submit">
                💾 Update Bus
            </button>
        </form>
    </div>
</div>
</body>
</html>