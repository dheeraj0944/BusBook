<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Login — BusBook</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        body {
            background: linear-gradient(135deg, #1a1a2e, #16213e, #0f3460);
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
        }

        /* ── Login Card ── */
        .login-card {
            background: white;
            border-radius: 20px;
            padding: 48px 44px;
            width: 100%;
            max-width: 420px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.4);
        }

        .admin-badge {
            text-align: center;
            margin-bottom: 28px;
        }

        .admin-badge .icon {
            width: 72px;
            height: 72px;
            border-radius: 50%;
            background: linear-gradient(135deg, #1a73e8, #0d47a1);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 32px;
            margin: 0 auto 14px;
        }

        .admin-badge h2 {
            font-size: 26px;
            color: #1a1a1a;
            font-weight: 700;
        }

        .admin-badge p {
            font-size: 14px;
            color: #777;
            margin-top: 4px;
        }

        /* ── Form ── */
        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            font-size: 13px;
            font-weight: 600;
            color: #555;
            margin-bottom: 6px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .input-wrapper {
            position: relative;
        }

        .input-wrapper .input-icon {
            position: absolute;
            left: 14px;
            top: 50%;
            transform: translateY(-50%);
            font-size: 16px;
        }

        .form-group input {
            width: 100%;
            padding: 12px 16px 12px 42px;
            border: 2px solid #e0e0e0;
            border-radius: 8px;
            font-size: 15px;
            color: #333;
            outline: none;
            transition: border-color 0.2s;
        }

        .form-group input:focus {
            border-color: #1a73e8;
        }

        .btn-login {
            width: 100%;
            background: linear-gradient(135deg, #1a73e8, #0d47a1);
            color: white;
            border: none;
            padding: 14px;
            border-radius: 8px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            transition: opacity 0.2s;
            margin-top: 8px;
        }

        .btn-login:hover { opacity: 0.9; }

        /* ── Alert ── */
        .alert {
            padding: 12px 16px;
            border-radius: 8px;
            font-size: 14px;
            font-weight: 500;
            margin-bottom: 20px;
            background-color: #ffebee;
            color: #c62828;
            border-left: 4px solid #c62828;
        }

        /* ── Back Link ── */
        .back-link {
            text-align: center;
            margin-top: 24px;
            font-size: 14px;
            color: #777;
        }

        .back-link a {
            color: #1a73e8;
            font-weight: 600;
            text-decoration: none;
        }

        .back-link a:hover { text-decoration: underline; }

        /* ── Footer ── */
        .footer-text {
            color: rgba(255,255,255,0.4);
            font-size: 13px;
            margin-top: 28px;
        }
    </style>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/premium-dark.css"/>
    <script src="${pageContext.request.contextPath}/assets/js/theme-toggle.js" defer></script>
</head>
<body>

    <!-- Login Card -->
    <div class="login-card">

        <!-- Admin Badge -->
        <div class="admin-badge">
            <div class="icon">🛡️</div>
            <h2>Admin Portal</h2>
            <p>Sign in to manage BusBook</p>
        </div>

        <!-- Alert -->
        <c:if test="${not empty errorMessage}">
            <div class="alert">${errorMessage}</div>
        </c:if>

        <!-- Login Form -->
        <form action="${pageContext.request.contextPath}/AdminServlet" method="post">
            <input type="hidden" name="action" value="login"/>

            <div class="form-group">
                <label>Username</label>
                <div class="input-wrapper">
                    <span class="input-icon">👤</span>
                    <input type="text" name="username"
                           placeholder="Enter admin username"
                           required/>
                </div>
            </div>

            <div class="form-group">
                <label>Password</label>
                <div class="input-wrapper">
                    <span class="input-icon">🔒</span>
                    <input type="password" name="password"
                           placeholder="Enter admin password"
                           required/>
                </div>
            </div>

            <button type="submit" class="btn-login">
                🔐 Sign In to Admin Panel
            </button>
        </form>

        <div class="back-link">
            <a href="${pageContext.request.contextPath}/HomeServlet">← Back to Main Site</a>
        </div>

    </div>

    <div class="footer-text">
        BusBook Admin Portal &copy; 2024
    </div>

</body>
</html>