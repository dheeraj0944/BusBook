<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Manage Users — BusBook Admin</title>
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
        .top-bar { margin-bottom:24px; }
        .top-bar h1 { font-size:24px; color:#1a1a1a; font-weight:700; }
        .table-card { background:white; border-radius:12px;
            box-shadow:0 2px 12px rgba(0,0,0,0.08); overflow:hidden; }
        table { width:100%; border-collapse:collapse; }
        th { background:#f0f2f5; padding:12px 16px; text-align:left;
            font-size:13px; font-weight:600; color:#555; text-transform:uppercase; }
        td { padding:14px 16px; font-size:14px; color:#333;
            border-bottom:1px solid #f0f2f5; }
        tr:last-child td { border-bottom:none; }
        tr:hover td { background:#fafafa; }
        .avatar-sm { width:36px; height:36px; border-radius:50%;
            background:#1a73e8; color:white; display:inline-flex;
            align-items:center; justify-content:center;
            font-weight:700; font-size:14px; margin-right:10px; }
        .user-cell { display:flex; align-items:center; }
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
        <a href="${pageContext.request.contextPath}/ScheduleServlet?action=list"><span>📅</span> Manage Schedules</a>
        <a href="${pageContext.request.contextPath}/AdminServlet?action=viewBookings"><span>📋</span> View Bookings</a>
        <a href="${pageContext.request.contextPath}/AdminServlet?action=viewUsers" class="active"><span>👥</span> Manage Users</a>
    </div>
    <div class="sidebar-footer">
        <a href="${pageContext.request.contextPath}/AdminServlet?action=logout" class="btn-logout-admin">🚪 Logout</a>
    </div>
</div>
<div class="main-content">
    <div class="top-bar">
        <h1>👥 Manage Users</h1>
    </div>
    <div class="table-card">
        <table>
            <thead>
                <tr>
                    <th>#</th><th>User</th><th>Email</th>
                    <th>Phone</th><th>Member Since</th>
                </tr>
            </thead>
            <tbody>
                <c:forEach var="user" items="${userList}" varStatus="st">
                    <tr>
                        <td>${st.index+1}</td>
                        <td>
                            <div class="user-cell">
                                <div class="avatar-sm">
                                    ${user.fullName.substring(0,1).toUpperCase()}
                                </div>
                                <strong>${user.fullName}</strong>
                            </div>
                        </td>
                        <td>${user.email}</td>
                        <td>${user.phone}</td>
                        <td>${user.createdAt}</td>
                    </tr>
                </c:forEach>
                <c:if test="${empty userList}">
                    <tr><td colspan="5"
                        style="text-align:center;padding:40px;color:#888;">
                        No users registered yet.</td></tr>
                </c:if>
            </tbody>
        </table>
    </div>
</div>
</body>
</html>