<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register — BusBook</title>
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

        .brand { text-align: center; z-index: 1; }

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

        .steps-list {
            margin-top: 40px;
            display: flex;
            flex-direction: column;
            gap: 20px;
            z-index: 1;
        }

        .step-item {
            display: flex;
            align-items: center;
            gap: 16px;
        }

        .step-num {
            width: 36px;
            height: 36px;
            background: linear-gradient(135deg, var(--primary), #a855f7);
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
            color: white;
            font-weight: 800;
            font-size: 14px;
            flex-shrink: 0;
        }

        .step-text {
            color: rgba(255,255,255,0.8);
            font-size: 14px;
        }

        .step-text strong {
            display: block;
            color: white;
            font-weight: 700;
            margin-bottom: 2px;
        }

        .right-panel {
            background: var(--bg);
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            padding: 40px 60px;
            overflow-y: auto;
        }

        .register-box {
            width: 100%;
            max-width: 420px;
        }

        .register-box h2 {
            font-size: 30px;
            font-weight: 800;
            color: var(--dark);
            margin-bottom: 8px;
        }

        .register-box p {
            font-size: 15px;
            color: var(--text-light);
            margin-bottom: 32px;
        }

        .form-group { margin-bottom: 18px; }

        .form-group label {
            display: block;
            font-size: 12px;
            font-weight: 700;
            color: var(--text-light);
            margin-bottom: 8px;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        .input-wrapper { position: relative; }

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
            padding: 13px 16px 13px 44px;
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

        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 16px;
        }

        .hint {
            font-size: 11px;
            color: var(--text-light);
            margin-top: 4px;
        }

        .btn-register {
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

        .btn-register:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(108,99,255,0.4);
        }

        .login-link {
            text-align: center;
            margin-top: 20px;
            font-size: 14px;
            color: var(--text-light);
        }

        .login-link a {
            color: var(--primary);
            font-weight: 700;
            text-decoration: none;
        }

        .login-link a:hover { text-decoration: underline; }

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
            margin-bottom: 28px;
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
            Join millions of happy travelers. Book smarter, travel better.
        </div>
    </div>
    <div class="steps-list">
        <div class="step-item">
            <div class="step-num">1</div>
            <div class="step-text">
                <strong>Create Account</strong>
                Fill in your basic details
            </div>
        </div>
        <div class="step-item">
            <div class="step-num">2</div>
            <div class="step-text">
                <strong>Search Buses</strong>
                Find buses across 500+ routes
            </div>
        </div>
        <div class="step-item">
            <div class="step-num">3</div>
            <div class="step-text">
                <strong>Book & Travel</strong>
                Instant confirmation, PDF ticket
            </div>
        </div>
    </div>
</div>

<!-- Right Panel -->
<div class="right-panel">
    <div class="register-box">
        <a href="${pageContext.request.contextPath}/HomeServlet"
           class="back-home">
            <i class="fas fa-arrow-left"></i> Back to Home
        </a>

        <h2>Create Account 🚌</h2>
        <p>Start booking bus tickets in minutes</p>

        <c:if test="${not empty errorMessage}">
            <div class="alert alert-error">
                <i class="fas fa-exclamation-circle"></i>
                ${errorMessage}
            </div>
        </c:if>

        <form action="${pageContext.request.contextPath}/UserServlet"
              method="post">
            <input type="hidden" name="action" value="register"/>

            <div class="form-group">
                <label>Full Name</label>
                <div class="input-wrapper">
                    <i class="fas fa-user"></i>
                    <input type="text" name="fullName"
                           placeholder="Enter your full name"
                           required minlength="3"/>
                </div>
            </div>

            <div class="form-group">
                <label>Email Address</label>
                <div class="input-wrapper">
                    <i class="fas fa-envelope"></i>
                    <input type="email" name="email"
                           placeholder="Enter your email" required/>
                </div>
            </div>

            <div class="form-group">
                <label>Phone Number</label>
                <div class="input-wrapper">
                    <i class="fas fa-phone"></i>
                    <input type="tel" name="phone"
                           placeholder="10 digit mobile number"
                           required pattern="[0-9]{10}"/>
                </div>
                <div class="hint">Enter 10 digit mobile number</div>
            </div>

            <div class="form-row">
                <div class="form-group">
                    <label>Password</label>
                    <div class="input-wrapper">
                        <i class="fas fa-lock"></i>
                        <input type="password" name="password"
                               placeholder="Min 6 chars"
                               required minlength="6"
                               id="password"/>
                    </div>
                </div>
                <div class="form-group">
                    <label>Confirm Password</label>
                    <div class="input-wrapper">
                        <i class="fas fa-lock"></i>
                        <input type="password" name="confirmPassword"
                               placeholder="Repeat password"
                               required minlength="6"
                               id="confirmPassword"/>
                    </div>
                </div>
            </div>

            <button type="submit" class="btn-register"
                    onclick="return validateForm()">
                <i class="fas fa-user-plus"></i>
                Create My Account
            </button>
        </form>

        <div class="login-link">
            Already have an account?
            <a href="${pageContext.request.contextPath}/pages/login.jsp">
                Sign in here
            </a>
        </div>
    </div>
</div>

<script>
function validateForm() {
    const p = document.getElementById('password').value;
    const c = document.getElementById('confirmPassword').value;
    if (p !== c) {
        alert('Passwords do not match!');
        return false;
    }
    return true;
}
</script>

</body>
</html>