<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login — BusBook</title>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"/>
    <style>
        :root {
            --primary: #6c63ff;
            --primary-dark: #5a52d5;
            --dark: #1a1a2e;
            --bg: #f8f9ff;
            --border: #e2e8f0;
            --text: #2d3748;
            --text-light: #718096;
        }

        * { margin:0; padding:0; box-sizing:border-box;
            font-family:'Segoe UI',system-ui,sans-serif; }

        body {
            min-height: 100vh;
            display: grid;
            grid-template-columns: 1fr 1fr;
        }

        /* Left Panel */
        .left-panel {
            background: linear-gradient(135deg, var(--dark), #0f3460);
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            padding: 60px;
            position: relative;
            overflow: hidden;
        }

        .left-panel::before {
            content: '';
            position: absolute;
            width: 400px;
            height: 400px;
            background: radial-gradient(circle,
                rgba(108,99,255,0.3) 0%, transparent 70%);
            top: -100px;
            right: -100px;
            border-radius: 50%;
        }

        .left-panel::after {
            content: '';
            position: absolute;
            width: 300px;
            height: 300px;
            background: radial-gradient(circle,
                rgba(255,101,132,0.2) 0%, transparent 70%);
            bottom: -50px;
            left: -50px;
            border-radius: 50%;
        }

        .brand {
            text-align: center;
            z-index: 1;
        }

        .brand-icon {
            width: 80px;
            height: 80px;
            background: linear-gradient(135deg, var(--primary), #a855f7);
            border-radius: 24px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 36px;
            color: white;
            margin: 0 auto 24px;
            box-shadow: 0 8px 32px rgba(108,99,255,0.4);
        }

        .brand-name {
            font-size: 36px;
            font-weight: 800;
            color: white;
            margin-bottom: 12px;
        }

        .brand-name span { color: var(--primary); }

        .brand-desc {
            font-size: 15px;
            color: rgba(255,255,255,0.6);
            line-height: 1.7;
            max-width: 320px;
            margin: 0 auto;
        }

        .features-list {
            margin-top: 40px;
            display: flex;
            flex-direction: column;
            gap: 16px;
            z-index: 1;
        }

        .feature-item {
            display: flex;
            align-items: center;
            gap: 12px;
            color: rgba(255,255,255,0.8);
            font-size: 14px;
        }

        .feature-item i {
            width: 32px;
            height: 32px;
            background: rgba(108,99,255,0.3);
            border-radius: 8px;
            display: flex;
            align-items: center;
            justify-content: center;
            color: #a78bfa;
            font-size: 14px;
            flex-shrink: 0;
        }

        /* Right Panel */
        .right-panel {
            background: var(--bg);
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            padding: 60px;
        }

        .login-box {
            width: 100%;
            max-width: 420px;
        }

        .login-box h2 {
            font-size: 32px;
            font-weight: 800;
            color: var(--dark);
            margin-bottom: 8px;
        }

        .login-box p {
            font-size: 15px;
            color: var(--text-light);
            margin-bottom: 36px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            font-size: 12px;
            font-weight: 700;
            color: var(--text-light);
            margin-bottom: 8px;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .input-wrapper {
            position: relative;
        }

        .input-wrapper i {
            position: absolute;
            left: 16px;
            top: 50%;
            transform: translateY(-50%);
            color: var(--text-light);
            font-size: 15px;
        }

        .form-group input {
            width: 100%;
            padding: 14px 16px 14px 44px;
            border: 2px solid var(--border);
            border-radius: 12px;
            font-size: 15px;
            color: var(--text);
            outline: none;
            transition: all 0.2s;
            background: white;
        }

        .form-group input:focus {
            border-color: var(--primary);
            box-shadow: 0 0 0 3px rgba(108,99,255,0.1);
        }

        .btn-login {
            width: 100%;
            background: linear-gradient(135deg, var(--primary), var(--primary-dark));
            color: white;
            border: none;
            padding: 15px;
            border-radius: 12px;
            font-size: 16px;
            font-weight: 700;
            cursor: pointer;
            transition: all 0.3s;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            margin-top: 8px;
        }

        .btn-login:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(108,99,255,0.4);
        }

        .divider {
            display: flex;
            align-items: center;
            gap: 12px;
            margin: 24px 0;
            color: var(--text-light);
            font-size: 13px;
        }

        .divider::before, .divider::after {
            content: '';
            flex: 1;
            height: 1px;
            background: var(--border);
        }

        .register-link {
            text-align: center;
            font-size: 14px;
            color: var(--text-light);
        }

        .register-link a {
            color: var(--primary);
            font-weight: 700;
            text-decoration: none;
        }

        .register-link a:hover { text-decoration: underline; }

        .alert {
            padding: 14px 16px;
            border-radius: 10px;
            font-size: 14px;
            font-weight: 500;
            margin-bottom: 20px;
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .alert-success {
            background: #f0fdf4;
            color: #15803d;
            border-left: 4px solid #22c55e;
        }

        .alert-error {
            background: #fef2f2;
            color: #dc2626;
            border-left: 4px solid #ef4444;
        }

        .back-home {
            display: flex;
            align-items: center;
            gap: 6px;
            color: var(--text-light);
            text-decoration: none;
            font-size: 13px;
            margin-bottom: 32px;
            transition: color 0.2s;
        }

        .back-home:hover { color: var(--primary); }
    </style>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/premium-dark.css"/>
    <script src="${pageContext.request.contextPath}/assets/js/theme-toggle.js" defer></script>
</head>
<body>

<!-- Left Panel -->
<div class="left-panel">
    <div class="brand">
        <div class="brand-icon">
            <i class="fas fa-bus"></i>
        </div>
        <div class="brand-name">Bus<span>Book</span></div>
        <div class="brand-desc">
            India's most trusted bus booking platform.
            Book tickets instantly across 500+ routes.
        </div>
    </div>
    <div class="features-list">
        <div class="feature-item">
            <i class="fas fa-bolt"></i>
            Instant booking confirmation
        </div>
        <div class="feature-item">
            <i class="fas fa-chair"></i>
            Choose your preferred seat
        </div>
        <div class="feature-item">
            <i class="fas fa-shield-alt"></i>
            100% secure payments
        </div>
        <div class="feature-item">
            <i class="fas fa-undo"></i>
            Easy cancellation & refunds
        </div>
    </div>
</div>

<!-- Right Panel -->
<div class="right-panel">
    <div class="login-box">
        <a href="${pageContext.request.contextPath}/HomeServlet"
           class="back-home">
            <i class="fas fa-arrow-left"></i> Back to Home
        </a>

        <h2>Welcome Back! 👋</h2>
        <p>Sign in to your BusBook account</p>

        <c:if test="${not empty successMessage}">
            <div class="alert alert-success">
                <i class="fas fa-check-circle"></i>
                ${successMessage}
            </div>
        </c:if>
        <c:if test="${not empty errorMessage}">
            <div class="alert alert-error">
                <i class="fas fa-exclamation-circle"></i>
                ${errorMessage}
            </div>
        </c:if>

        <form action="${pageContext.request.contextPath}/UserServlet"
              method="post">
            <input type="hidden" name="action" value="login"/>

            <div class="form-group">
                <label>Email Address</label>
                <div class="input-wrapper">
                    <i class="fas fa-envelope"></i>
                    <input type="email" name="email"
                           placeholder="Enter your email" required/>
                </div>
            </div>

            <div class="form-group">
                <label>Password</label>
                <div class="input-wrapper">
                    <i class="fas fa-lock"></i>
                    <input type="password" name="password"
                           placeholder="Enter your password" required/>
                </div>
            </div>

            <button type="submit" class="btn-login">
                <i class="fas fa-sign-in-alt"></i>
                Sign In
            </button>
        </form>

        <div class="divider">or</div>

        <div class="register-link">
            Don't have an account?
            <a href="${pageContext.request.contextPath}/pages/register.jsp">
                Create one here
            </a>
        </div>
    </div>
</div>

</body>
</html>