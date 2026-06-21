<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard — BusBook</title>
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"/>
    <script src="https://cdnjs.cloudflare.com/ajax/libs/Chart.js/4.4.0/chart.umd.min.js">
    </script>
    <style>
        :root {
            --primary: #6c63ff;
            --dark: #1a1a2e;
            --darker: #16213e;
            --bg: #f8f9ff;
            --card: #ffffff;
            --text: #2d3748;
            --text-light: #718096;
            --border: #e2e8f0;
            --shadow: 0 4px 20px rgba(108,99,255,0.1);
        }

        * { margin:0; padding:0; box-sizing:border-box;
            font-family:'Segoe UI',system-ui,sans-serif; }
        body { background:var(--bg); display:flex; min-height:100vh; }

        /* Sidebar */
        .sidebar {
            width: 250px;
            background: linear-gradient(180deg, var(--dark), var(--darker));
            min-height: 100vh;
            padding: 0;
            position: fixed;
            top: 0; left: 0;
            display: flex;
            flex-direction: column;
        }

        .sidebar-brand {
            padding: 28px 24px;
            border-bottom: 1px solid rgba(255,255,255,0.1);
        }

        .sidebar-brand .brand-name {
            font-size: 22px;
            font-weight: 800;
            color: white;
        }

        .sidebar-brand .brand-name span { color: var(--primary); }

        .sidebar-brand .brand-sub {
            font-size: 11px;
            color: rgba(255,255,255,0.4);
            margin-top: 3px;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .sidebar-nav { padding: 16px 0; flex: 1; }

        .nav-section-title {
            font-size: 10px;
            font-weight: 700;
            color: rgba(255,255,255,0.3);
            text-transform: uppercase;
            letter-spacing: 1.5px;
            padding: 12px 24px 8px;
        }

        .sidebar-nav a {
            display: flex;
            align-items: center;
            gap: 12px;
            color: rgba(255,255,255,0.65);
            text-decoration: none;
            padding: 12px 24px;
            font-size: 14px;
            font-weight: 500;
            transition: all 0.2s;
            border-left: 3px solid transparent;
        }

        .sidebar-nav a:hover {
            background: rgba(255,255,255,0.08);
            color: white;
            border-left-color: rgba(108,99,255,0.5);
        }

        .sidebar-nav a.active {
            background: rgba(108,99,255,0.15);
            color: white;
            border-left-color: var(--primary);
        }

        .sidebar-nav a i {
            width: 18px;
            text-align: center;
            font-size: 15px;
        }

        .sidebar-footer {
            padding: 16px 24px;
            border-top: 1px solid rgba(255,255,255,0.1);
        }

        .btn-logout {
            display: flex;
            align-items: center;
            gap: 8px;
            color: rgba(255,255,255,0.7);
            text-decoration: none;
            font-size: 14px;
            font-weight: 500;
            transition: color 0.2s;
        }

        .btn-logout:hover { color: #ff6584; }

        /* Main */
        .main {
            margin-left: 250px;
            flex: 1;
            padding: 30px;
        }

        .top-bar {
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

        .admin-badge {
            display: flex;
            align-items: center;
            gap: 10px;
            background: white;
            border-radius: 12px;
            padding: 10px 16px;
            box-shadow: var(--shadow);
        }

        .admin-avatar {
            width: 36px;
            height: 36px;
            border-radius: 50%;
            background: linear-gradient(135deg, var(--primary), #a855f7);
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-weight: 800;
            font-size: 14px;
        }

        .admin-name {
            font-size: 14px;
            font-weight: 700;
            color: var(--dark);
        }

        .admin-role {
            font-size: 11px;
            color: var(--text-light);
        }

        /* Stats Grid */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
            margin-bottom: 28px;
        }

        .stat-card {
            background: white;
            border-radius: 16px;
            padding: 24px;
            box-shadow: var(--shadow);
            display: flex;
            align-items: center;
            gap: 20px;
            transition: transform 0.2s;
            border-left: 4px solid transparent;
        }

        .stat-card:hover { transform: translateY(-3px); }
        .stat-card.blue { border-left-color: #3b82f6; }
        .stat-card.green { border-left-color: #10b981; }
        .stat-card.purple { border-left-color: #8b5cf6; }
        .stat-card.orange { border-left-color: #f59e0b; }
        .stat-card.red { border-left-color: #ef4444; }
        .stat-card.teal { border-left-color: #14b8a6; }

        .stat-icon {
            width: 56px;
            height: 56px;
            border-radius: 14px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 22px;
            flex-shrink: 0;
        }

        .icon-blue { background:#eff6ff; color:#3b82f6; }
        .icon-green { background:#f0fdf4; color:#10b981; }
        .icon-purple { background:#f5f3ff; color:#8b5cf6; }
        .icon-orange { background:#fffbeb; color:#f59e0b; }
        .icon-red { background:#fef2f2; color:#ef4444; }
        .icon-teal { background:#f0fdfa; color:#14b8a6; }

        .stat-value {
            font-size: 30px;
            font-weight: 800;
            color: var(--dark);
        }

        .stat-label {
            font-size: 13px;
            color: var(--text-light);
            margin-top: 2px;
        }

        .stat-change {
            font-size: 12px;
            color: #10b981;
            font-weight: 600;
            margin-top: 4px;
        }

        /* Charts Row */
        .charts-row {
            display: grid;
            grid-template-columns: 2fr 1fr;
            gap: 20px;
            margin-bottom: 28px;
        }

        .chart-card {
            background: white;
            border-radius: 16px;
            padding: 24px;
            box-shadow: var(--shadow);
        }

        .chart-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
        }

        .chart-title {
            font-size: 16px;
            font-weight: 800;
            color: var(--dark);
        }

        .chart-subtitle {
            font-size: 12px;
            color: var(--text-light);
            margin-top: 2px;
        }

        .chart-badge {
            background: var(--bg);
            border-radius: 8px;
            padding: 6px 12px;
            font-size: 12px;
            font-weight: 600;
            color: var(--text-light);
        }

        /* Quick Actions */
        .quick-actions {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 16px;
            margin-bottom: 28px;
        }

        .action-card {
            background: white;
            border-radius: 14px;
            padding: 20px;
            text-align: center;
            text-decoration: none;
            box-shadow: var(--shadow);
            transition: all 0.3s;
            border: 2px solid transparent;
        }

        .action-card:hover {
            border-color: var(--primary);
            transform: translateY(-3px);
        }

        .action-icon {
            width: 52px;
            height: 52px;
            border-radius: 14px;
            background: linear-gradient(135deg, var(--primary), #a855f7);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 22px;
            margin: 0 auto 12px;
            color: white;
        }

        .action-label {
            font-size: 13px;
            font-weight: 700;
            color: var(--dark);
        }
    </style>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/premium-dark.css"/>
    <script src="${pageContext.request.contextPath}/assets/js/theme-toggle.js" defer></script>
</head>
<body>

<!-- Sidebar -->
<div class="sidebar">
    <div class="sidebar-brand">
        <div class="brand-name">Bus<span>Book</span></div>
        <div class="brand-sub">Admin Portal</div>
    </div>

    <div class="sidebar-nav">
        <div class="nav-section-title">Main</div>
        <a href="${pageContext.request.contextPath}/AdminServlet?action=dashboard" class="active">
            <i class="fas fa-chart-pie"></i> Dashboard</a>

        <div class="nav-section-title">Management</div>
        <a href="${pageContext.request.contextPath}/BusServlet?action=list">
            <i class="fas fa-bus"></i> Manage Buses</a>
        <a href="${pageContext.request.contextPath}/RouteServlet?action=list">
            <i class="fas fa-route"></i> Manage Routes</a>
        <a href="${pageContext.request.contextPath}/ScheduleServlet?action=list">
            <i class="fas fa-calendar-alt"></i> Schedules</a>
        <a href="${pageContext.request.contextPath}/AdminServlet?action=viewBookings">
            <i class="fas fa-ticket-alt"></i> Bookings</a>
        <a href="${pageContext.request.contextPath}/AdminServlet?action=viewUsers">
            <i class="fas fa-users"></i> Users</a>
        <a href="${pageContext.request.contextPath}/CouponServlet?action=list">
            <i class="fas fa-tag"></i> Coupons</a>
    </div>

    <div class="sidebar-footer">
        <a href="${pageContext.request.contextPath}/AdminServlet?action=logout" class="btn-logout">
            <i class="fas fa-sign-out-alt"></i> Logout
        </a>
    </div>
</div>

<!-- Main Content -->
<div class="main">

    <!-- Top Bar -->
    <div class="top-bar">
        <div>
            <div class="page-title">Dashboard</div>
            <div class="page-subtitle">
                Welcome back! Here's what's happening today.
            </div>
        </div>
        <div class="admin-badge">
            <div class="admin-avatar">A</div>
            <div>
                <div class="admin-name">${sessionScope.adminUsername}</div>
                <div class="admin-role">Super Admin</div>
            </div>
        </div>
    </div>

    <!-- Stats Grid -->
    <div class="stats-grid">
        <div class="stat-card blue">
            <div class="stat-icon icon-blue">
                <i class="fas fa-users"></i>
            </div>
            <div>
                <div class="stat-value">${totalUsers}</div>
                <div class="stat-label">Total Users</div>
                <div class="stat-change">↑ Registered users</div>
            </div>
        </div>
        <div class="stat-card orange">
            <div class="stat-icon icon-orange">
                <i class="fas fa-bus"></i>
            </div>
            <div>
                <div class="stat-value">${totalBuses}</div>
                <div class="stat-label">Total Buses</div>
                <div class="stat-change">Fleet size</div>
            </div>
        </div>
        <div class="stat-card purple">
            <div class="stat-icon icon-purple">
                <i class="fas fa-route"></i>
            </div>
            <div>
                <div class="stat-value">${totalRoutes}</div>
                <div class="stat-label">Active Routes</div>
                <div class="stat-change">Across India</div>
            </div>
        </div>
        <div class="stat-card green">
            <div class="stat-icon icon-green">
                <i class="fas fa-ticket-alt"></i>
            </div>
            <div>
                <div class="stat-value">${totalBookings}</div>
                <div class="stat-label">Total Bookings</div>
                <div class="stat-change">All time</div>
            </div>
        </div>
        <div class="stat-card red">
            <div class="stat-icon icon-red">
                <i class="fas fa-times-circle"></i>
            </div>
            <div>
                <div class="stat-value">${totalCancellations}</div>
                <div class="stat-label">Cancellations</div>
                <div class="stat-change">Refunds processed</div>
            </div>
        </div>
        <div class="stat-card teal">
            <div class="stat-icon icon-teal">
                <i class="fas fa-rupee-sign"></i>
            </div>
            <div>
                <div class="stat-value">₹${totalRevenue}</div>
                <div class="stat-label">Total Revenue</div>
                <div class="stat-change">↑ Confirmed bookings</div>
            </div>
        </div>
    </div>

    <!-- Charts Row -->
    <div class="charts-row">

        <!-- Revenue Chart -->
        <div class="chart-card">
            <div class="chart-header">
                <div>
                    <div class="chart-title">Revenue Overview</div>
                    <div class="chart-subtitle">Monthly booking revenue</div>
                </div>
                <div class="chart-badge">2024</div>
            </div>
            <canvas id="revenueChart" height="120"></canvas>
        </div>

        <!-- Booking Status Chart -->
        <div class="chart-card">
            <div class="chart-header">
                <div>
                    <div class="chart-title">Booking Status</div>
                    <div class="chart-subtitle">Confirmed vs Cancelled</div>
                </div>
            </div>
            <canvas id="statusChart" height="160"></canvas>
        </div>

    </div>

    <!-- Quick Actions -->
    <div style="font-size:16px;font-weight:800;color:var(--dark);
                margin-bottom:16px;">
        ⚡ Quick Actions
    </div>
    <div class="quick-actions">
        <a href="${pageContext.request.contextPath}/BusServlet?action=showAdd" class="action-card">
            <div class="action-icon">
                <i class="fas fa-plus"></i>
            </div>
            <div class="action-label">Add New Bus</div>
        </a>
        <a href="${pageContext.request.contextPath}/RouteServlet?action=showAdd" class="action-card">
            <div class="action-icon">
                <i class="fas fa-route"></i>
            </div>
            <div class="action-label">Add New Route</div>
        </a>
        <a href="${pageContext.request.contextPath}/ScheduleServlet?action=showAdd" class="action-card">
            <div class="action-icon">
                <i class="fas fa-calendar-plus"></i>
            </div>
            <div class="action-label">Add Schedule</div>
        </a>
        <a href="${pageContext.request.contextPath}/CouponServlet?action=list" class="action-card">
            <div class="action-icon">
                <i class="fas fa-tag"></i>
            </div>
            <div class="action-label">Manage Coupons</div>
        </a>
    </div>

</div>

<script>
    // Revenue Chart
    const revenueCtx = document.getElementById('revenueChart').getContext('2d');
    new Chart(revenueCtx, {
        type: 'bar',
        data: {
            labels: ['Jan','Feb','Mar','Apr','May','Jun',
                     'Jul','Aug','Sep','Oct','Nov','Dec'],
            datasets: [{
                label: 'Revenue (₹)',
                data: [45000, 52000, 48000, 61000, 55000, 67000,
                       72000, 68000, 75000, 80000, 85000,
                       ${totalRevenue > 0 ? totalRevenue : 90000}],
                backgroundColor: 'rgba(108,99,255,0.8)',
                borderRadius: 8,
                borderSkipped: false,
            }]
        },
        options: {
            responsive: true,
            plugins: {
                legend: { display: false }
            },
            scales: {
                y: {
                    beginAtZero: true,
                    grid: { color: 'rgba(0,0,0,0.05)' },
                    ticks: {
                        callback: val => '₹' + (val/1000).toFixed(0) + 'K'
                    }
                },
                x: { grid: { display: false } }
            }
        }
    });

    // Status Chart
    const statusCtx = document.getElementById('statusChart').getContext('2d');
    const confirmed = ${totalBookings} - ${totalCancellations};
    new Chart(statusCtx, {
        type: 'doughnut',
        data: {
            labels: ['Confirmed', 'Cancelled'],
            datasets: [{
                data: [confirmed > 0 ? confirmed : 1,
                       ${totalCancellations} > 0 ? ${totalCancellations} : 0],
                backgroundColor: ['#10b981', '#ef4444'],
                borderWidth: 0,
                hoverOffset: 4
            }]
        },
        options: {
            responsive: true,
            cutout: '70%',
            plugins: {
                legend: {
                    position: 'bottom',
                    labels: { padding: 20, font: { size: 13 } }
                }
            }
        }
    });
</script>

</body>
</html>