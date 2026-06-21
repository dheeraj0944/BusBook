<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Manage Coupons — BusBook Admin</title>
    <style>
        * { margin:0; padding:0; box-sizing:border-box;
            font-family:'Segoe UI',system-ui,sans-serif; }
        body { background:#f8f9ff; min-height:100vh; display:flex; }
        .sidebar { width:240px; background:linear-gradient(180deg,#1a1a2e,#16213e);
            min-height:100vh; padding:24px 0; position:fixed; top:0; left:0; }
        .sidebar-logo { color:white; font-size:22px; font-weight:700;
            padding:0 24px 24px;
            border-bottom:1px solid rgba(255,255,255,0.1); margin-bottom:16px; }
        .sidebar-logo span { color:#6c63ff; }
        .sidebar-menu a { display:flex; align-items:center; gap:12px;
            color:rgba(255,255,255,0.7); text-decoration:none;
            padding:12px 24px; font-size:14px; font-weight:500; }
        .sidebar-menu a:hover, .sidebar-menu a.active {
            background:rgba(255,255,255,0.1); color:white;
            border-left:3px solid #6c63ff; }
        .sidebar-footer { position:absolute; bottom:20px;
            width:100%; padding:0 24px; }
        .btn-logout-admin { display:block; background:rgba(255,255,255,0.1);
            color:white; text-decoration:none; padding:10px 16px;
            border-radius:8px; font-size:14px; font-weight:600; text-align:center; }
        .main-content { margin-left:240px; flex:1; padding:30px; }
        .top-bar { display:flex; justify-content:space-between;
            align-items:center; margin-bottom:24px; }
        .top-bar h1 { font-size:24px; color:#1a1a2e; font-weight:800; }

        .layout { display:grid; grid-template-columns:1fr 380px; gap:24px; }

        .table-card { background:white; border-radius:16px;
            box-shadow:0 4px 20px rgba(108,99,255,0.1); overflow:hidden; }
        table { width:100%; border-collapse:collapse; }
        th { background:#f8f9ff; padding:12px 16px; text-align:left;
            font-size:12px; font-weight:700; color:#718096;
            text-transform:uppercase; letter-spacing:1px; }
        td { padding:14px 16px; font-size:14px; color:#2d3748;
            border-bottom:1px solid #f0f0f0; }
        tr:last-child td { border-bottom:none; }
        tr:hover td { background:#fafafa; }

        .badge-active { background:#dcfce7; color:#15803d;
            padding:4px 10px; border-radius:20px;
            font-size:12px; font-weight:700; }
        .badge-inactive { background:#fee2e2; color:#dc2626;
            padding:4px 10px; border-radius:20px;
            font-size:12px; font-weight:700; }

        .btn-toggle { padding:6px 14px; border-radius:6px;
            font-size:12px; font-weight:600; cursor:pointer;
            border:none; transition:all 0.2s; }
        .btn-toggle-off { background:#fee2e2; color:#dc2626; }
        .btn-toggle-on { background:#dcfce7; color:#15803d; }

        .form-card { background:white; border-radius:16px; padding:28px;
            box-shadow:0 4px 20px rgba(108,99,255,0.1);
            height:fit-content; }
        .form-card h3 { font-size:18px; font-weight:800; color:#1a1a2e;
            margin-bottom:20px; padding-bottom:12px;
            border-bottom:2px solid #f0f0f0; }
        .form-group { margin-bottom:16px; }
        .form-group label { display:block; font-size:12px; font-weight:700;
            color:#718096; margin-bottom:6px; text-transform:uppercase;
            letter-spacing:0.5px; }
        .form-group input { width:100%; padding:11px 14px;
            border:2px solid #e2e8f0; border-radius:8px;
            font-size:14px; color:#2d3748; outline:none; }
        .form-group input:focus { border-color:#6c63ff; }
        .form-row { display:grid; grid-template-columns:1fr 1fr; gap:12px; }
        .btn-submit { background:linear-gradient(135deg,#6c63ff,#5a52d5);
            color:white; border:none; padding:13px 28px;
            border-radius:10px; font-size:15px; font-weight:700;
            cursor:pointer; width:100%; margin-top:8px; }
        .btn-submit:hover { opacity:0.9; }
        .alert { padding:12px 16px; border-radius:8px; margin-bottom:16px; font-size:14px; }
        .alert-success { background:#dcfce7; color:#15803d; border:1px solid #bbf7d0; }
        .alert-error { background:#fee2e2; color:#b91c1c; border:1px solid #fecaca; }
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
        <a href="${pageContext.request.contextPath}/AdminServlet?action=viewUsers"><span>👥</span> Manage Users</a>
        <a href="${pageContext.request.contextPath}/CouponServlet?action=list" class="active">
            <span>🎟️</span> Coupons</a>
    </div>
    <div class="sidebar-footer">
        <a href="${pageContext.request.contextPath}/AdminServlet?action=logout" class="btn-logout-admin">
            🚪 Logout</a>
    </div>
</div>

<div class="main-content">
    <div class="top-bar">
        <h1>🎟️ Manage Coupons</h1>
    </div>

    <c:if test="${not empty successMessage}">
        <div class="alert alert-success">${successMessage}</div>
    </c:if>
    <c:if test="${not empty errorMessage}">
        <div class="alert alert-error">${errorMessage}</div>
    </c:if>

    <div class="layout">
        <!-- Coupons Table -->
        <div class="table-card">
            <table>
                <thead>
                    <tr>
                        <th>Code</th>
                        <th>Discount</th>
                        <th>Max Disc.</th>
                        <th>Min Amt.</th>
                        <th>Valid Till</th>
                        <th>Used</th>
                        <th>Status</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="c" items="${couponList}">
                        <tr>
                            <td><strong>${c.couponCode}</strong></td>
                            <td>${c.discountPercent}%</td>
                            <td>₹${c.maxDiscount}</td>
                            <td>₹${c.minBookingAmount}</td>
                            <td>${c.validTo}</td>
                            <td>${c.usedCount}/${c.usageLimit}</td>
                            <td>
                                <c:choose>
                                    <c:when test="${c.active}">
                                        <span class="badge-active">Active</span>
                                    </c:when>
                                    <c:otherwise>
                                        <span class="badge-inactive">Inactive</span>
                                    </c:otherwise>
                                </c:choose>
                            </td>
                            <td>
                                <form action="${pageContext.request.contextPath}/CouponServlet" method="post"
                                      style="display:inline">
                                    <input type="hidden" name="action"
                                           value="toggle"/>
                                    <input type="hidden" name="couponId"
                                           value="${c.couponId}"/>
                                    <button type="submit"
                                            class="btn-toggle
                                            ${c.active ? 'btn-toggle-off' : 'btn-toggle-on'}">
                                        ${c.active ? 'Deactivate' : 'Activate'}
                                    </button>
                                </form>
                            </td>
                        </tr>
                    </c:forEach>
                    <c:if test="${empty couponList}">
                        <tr><td colspan="8"
                            style="text-align:center;padding:40px;color:#718096;">
                            No coupons yet. Add your first coupon!</td></tr>
                    </c:if>
                </tbody>
            </table>
        </div>

        <!-- Add Coupon Form -->
        <div class="form-card">
            <h3>➕ Add New Coupon</h3>
            <form action="${pageContext.request.contextPath}/CouponServlet" method="post">
                <input type="hidden" name="action" value="add"/>
                <div class="form-group">
                    <label>Coupon Code</label>
                    <input type="text" name="couponCode"
                           placeholder="e.g. SAVE20" required
                           style="text-transform:uppercase;letter-spacing:2px;
                                  font-weight:700;"/>
                </div>
                <div class="form-row">
                    <div class="form-group">
                        <label>Discount %</label>
                        <input type="number" name="discountPercent"
                               placeholder="e.g. 20" min="1" max="100" required/>
                    </div>
                    <div class="form-group">
                        <label>Max Discount (₹)</label>
                        <input type="number" name="maxDiscount"
                               placeholder="e.g. 200" min="1" required/>
                    </div>
                </div>
                <div class="form-group">
                    <label>Min Booking Amount (₹)</label>
                    <input type="number" name="minBookingAmount"
                           placeholder="e.g. 500" min="0" required/>
                </div>
                <div class="form-row">
                    <div class="form-group">
                        <label>Valid From</label>
                        <input type="date" name="validFrom" required/>
                    </div>
                    <div class="form-group">
                        <label>Valid To</label>
                        <input type="date" name="validTo" required/>
                    </div>
                </div>
                <div class="form-group">
                    <label>Usage Limit</label>
                    <input type="number" name="usageLimit"
                           placeholder="e.g. 100" min="1" required/>
                </div>
                <button type="submit" class="btn-submit">
                    ✅ Add Coupon
                </button>
            </form>
        </div>
    </div>
</div>
</body>
</html>