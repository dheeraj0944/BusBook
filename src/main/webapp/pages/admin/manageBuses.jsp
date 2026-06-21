<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Manage Buses — BusBook Admin</title>
    <style>
        * { margin:0; padding:0; box-sizing:border-box;
            font-family:'Segoe UI',Tahoma,Geneva,Verdana,sans-serif; }
        body { background:#f0f2f5; min-height:100vh; display:flex; }

        /* Sidebar */
        .sidebar {
            width:240px; background:linear-gradient(180deg,#1a1a2e,#16213e);
            min-height:100vh; padding:24px 0; position:fixed; top:0; left:0;
        }
        .sidebar-logo {
            color:white; font-size:22px; font-weight:700;
            padding:0 24px 24px;
            border-bottom:1px solid rgba(255,255,255,0.1); margin-bottom:16px;
        }
        .sidebar-logo span { color:#ffd600; }
        .sidebar-menu a {
            display:flex; align-items:center; gap:12px;
            color:rgba(255,255,255,0.7); text-decoration:none;
            padding:12px 24px; font-size:14px; font-weight:500; transition:all 0.2s;
        }
        .sidebar-menu a:hover, .sidebar-menu a.active {
            background:rgba(255,255,255,0.1); color:white;
            border-left:3px solid #ffd600;
        }
        .sidebar-footer {
            position:absolute; bottom:20px; width:100%; padding:0 24px;
        }
        .btn-logout-admin {
            display:block; background:rgba(255,255,255,0.1); color:white;
            text-decoration:none; padding:10px 16px; border-radius:8px;
            font-size:14px; font-weight:600; text-align:center;
        }
        .btn-logout-admin:hover { background:rgba(255,0,0,0.3); }

        /* Main */
        .main-content { margin-left:240px; flex:1; padding:30px; }
        .top-bar {
            display:flex; justify-content:space-between;
            align-items:center; margin-bottom:24px;
        }
        .top-bar h1 { font-size:24px; color:#1a1a1a; font-weight:700; }
        .btn-add {
            background:#1a73e8; color:white; padding:10px 22px;
            border-radius:8px; text-decoration:none;
            font-weight:600; font-size:14px;
        }
        .btn-add:hover { background:#1557b0; }

        /* Alert */
        .alert { padding:12px 16px; border-radius:8px; font-size:14px;
            font-weight:500; margin-bottom:20px; }
        .alert-success { background:#e8f5e9; color:#2e7d32;
            border-left:4px solid #2e7d32; }
        .alert-error { background:#ffebee; color:#c62828;
            border-left:4px solid #c62828; }

        /* Table Card */
        .table-card {
            background:white; border-radius:12px;
            box-shadow:0 2px 12px rgba(0,0,0,0.08); overflow:hidden;
        }
        table { width:100%; border-collapse:collapse; }
        th {
            background:#f0f2f5; padding:12px 16px; text-align:left;
            font-size:13px; font-weight:600; color:#555; text-transform:uppercase;
        }
        td { padding:14px 16px; font-size:14px; color:#333;
            border-bottom:1px solid #f0f2f5; }
        tr:last-child td { border-bottom:none; }
        tr:hover td { background:#fafafa; }

        .bus-type-badge {
            padding:4px 12px; border-radius:20px;
            font-size:12px; font-weight:600;
        }
        .type-ac { background:#e3f2fd; color:#1565c0; }
        .type-nonac { background:#fff3e0; color:#e65100; }
        .type-sleeper { background:#f3e5f5; color:#6a1b9a; }
        .type-semisleeper { background:#e8f5e9; color:#2e7d32; }

        .btn-edit {
            background:#1a73e8; color:white; padding:6px 14px;
            border-radius:6px; text-decoration:none;
            font-size:13px; font-weight:600; margin-right:6px;
        }
        .btn-delete {
            background:#c62828; color:white; padding:6px 14px;
            border-radius:6px; text-decoration:none;
            font-size:13px; font-weight:600; border:none; cursor:pointer;
        }
        .btn-edit:hover { background:#1557b0; }
        .btn-delete:hover { background:#b71c1c; }

        /* Add/Edit Form */
        .form-card {
            background:white; border-radius:12px; padding:28px;
            box-shadow:0 2px 12px rgba(0,0,0,0.08); margin-bottom:24px;
        }
        .form-card h3 {
            font-size:18px; color:#1a73e8; margin-bottom:20px;
            padding-bottom:12px; border-bottom:2px solid #f0f2f5;
        }
        .form-row { display:grid; grid-template-columns:1fr 1fr; gap:16px; }
        .form-group { margin-bottom:16px; }
        .form-group label {
            display:block; font-size:13px; font-weight:600;
            color:#555; margin-bottom:6px;
        }
        .form-group input, .form-group select {
            width:100%; padding:11px 14px;
            border:2px solid #e0e0e0; border-radius:8px;
            font-size:15px; color:#333; outline:none;
        }
        .form-group input:focus, .form-group select:focus {
            border-color:#1a73e8;
        }
        .btn-submit {
            background:#1a73e8; color:white; border:none;
            padding:12px 28px; border-radius:8px;
            font-size:15px; font-weight:600; cursor:pointer;
        }
        .btn-submit:hover { background:#1557b0; }
    </style>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/premium-dark.css?v=3"/>
    <script src="${pageContext.request.contextPath}/assets/js/theme-toggle.js?v=3" defer></script>
</head>
<body>

<!-- Sidebar -->
<div class="sidebar">
    <div class="sidebar-logo">Bus<span>Book</span> Admin</div>
    <div class="sidebar-menu">
        <a href="${pageContext.request.contextPath}/AdminServlet?action=dashboard">
            <span>📊</span> Dashboard</a>
        <a href="${pageContext.request.contextPath}/BusServlet?action=list" class="active">
            <span>🚌</span> Manage Buses</a>
        <a href="${pageContext.request.contextPath}/RouteServlet?action=list">
            <span>🗺️</span> Manage Routes</a>
        <a href="${pageContext.request.contextPath}/ScheduleServlet?action=list">
            <span>📅</span> Manage Schedules</a>
        <a href="${pageContext.request.contextPath}/AdminServlet?action=viewBookings">
            <span>📋</span> View Bookings</a>
        <a href="${pageContext.request.contextPath}/AdminServlet?action=viewUsers">
            <span>👥</span> Manage Users</a>
    </div>
    <div class="sidebar-footer">
        <a href="${pageContext.request.contextPath}/AdminServlet?action=logout" class="btn-logout-admin">
            🚪 Logout</a>
    </div>
</div>

<div class="main-content">
    <div class="top-bar">
        <h1>🚌 Manage Buses</h1>
        <a href="${pageContext.request.contextPath}/BusServlet?action=showAdd" class="btn-add">
            + Add New Bus</a>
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
                    <th>#</th>
                    <th>Bus Name</th>
                    <th>Bus Number</th>
                    <th>Type</th>
                    <th>Total Seats</th>
                    <th>Actions</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="bus" items="${busList}" varStatus="st">
                    <tr>
                        <td>${st.index + 1}</td>
                        <td><strong>${bus.busName}</strong></td>
                        <td>${bus.busNumber}</td>
                        <td>
                            <c:choose>
                                <c:when test="${bus.busType == 'AC'}">
                                    <span class="bus-type-badge type-ac">AC</span>
                                </c:when>
                                <c:when test="${bus.busType == 'Non-AC'}">
                                    <span class="bus-type-badge type-nonac">Non-AC</span>
                                </c:when>
                                <c:when test="${bus.busType == 'Sleeper'}">
                                    <span class="bus-type-badge type-sleeper">Sleeper</span>
                                </c:when>
                                <c:otherwise>
                                    <span class="bus-type-badge type-semisleeper">Semi-Sleeper</span>
                                </c:otherwise>
                            </c:choose>
                        </td>
                        <td>${bus.totalSeats}</td>
                        <td>
                            <a href="${pageContext.request.contextPath}/BusServlet?action=showEdit&busId=${bus.busId}"
                               class="btn-edit">Edit</a>
                            <a href="${pageContext.request.contextPath}/BusServlet?action=delete&busId=${bus.busId}"
                               class="btn-delete"
                               onclick="return confirm('Delete this bus?')">
                               Delete</a>
                        </td>
                    </tr>
                </c:forEach>
                <c:if test="${empty busList}">
                    <tr>
                        <td colspan="6" style="text-align:center;
                            padding:40px;color:#888;">
                            No buses found. Add your first bus!
                        </td>
                    </tr>
                </c:if>
            </tbody>
        </table>
    </div>
</div>
</body>
</html>