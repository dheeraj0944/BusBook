<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Payment — BusBook</title>
    <link rel="stylesheet"
          href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css"/>
    <style>
        :root {
            --primary: #6c63ff;
            --primary-dark: #5a52d5;
            --dark: #1a1a2e;
            --bg: #f8f9ff;
            --border: #e2e8f0;
            --shadow: 0 4px 20px rgba(108,99,255,0.1);
            --text: #2d3748;
            --text-light: #718096;
        }

        * { margin:0; padding:0; box-sizing:border-box;
            font-family:'Segoe UI',system-ui,sans-serif; }
        body { background:var(--bg); min-height:100vh;
               display:flex; flex-direction:column; }

        .navbar {
            background: var(--dark);
            padding: 16px 60px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .logo { font-size:24px; font-weight:800; color:white;
                text-decoration:none; }
        .logo span { color:var(--primary); }

        .nav-links a {
            color:rgba(255,255,255,0.8); text-decoration:none;
            padding:8px 14px; border-radius:8px; font-size:14px; margin-left:4px;
        }

        .nav-links a:hover { color:white; background:rgba(255,255,255,0.1); }

        .btn-logout { background:var(--primary)!important;
                      color:white!important; border-radius:20px!important; }

        .progress-bar {
            background: white;
            padding: 20px 40px;
            display: flex;
            justify-content: center;
            box-shadow: 0 2px 8px rgba(0,0,0,0.06);
        }

        .step { display:flex; align-items:center; gap:8px;
                font-size:14px; font-weight:600; color:#bbb; }
        .step.active { color:var(--primary); }
        .step.done { color:#15803d; }

        .step-number {
            width:28px; height:28px; border-radius:50%;
            background:#e0e0e0; color:#888;
            display:flex; align-items:center; justify-content:center;
            font-size:13px; font-weight:700;
        }

        .step.active .step-number { background:var(--primary); color:white; }
        .step.done .step-number { background:#15803d; color:white; }

        .step-divider { width:60px; height:2px; background:#e0e0e0;
                        margin:0 8px; align-self:center; }
        .step-divider.done { background:#15803d; }

        .container {
            max-width: 900px;
            margin: 30px auto;
            padding: 0 20px;
            flex: 1;
            width: 100%;
            display: grid;
            grid-template-columns: 1fr 320px;
            gap: 24px;
            align-items: start;
        }

        .payment-card {
            background: white;
            border-radius: 16px;
            padding: 32px;
            box-shadow: var(--shadow);
        }

        .payment-card h3 {
            font-size: 20px;
            font-weight: 800;
            color: var(--dark);
            margin-bottom: 24px;
        }

        .payment-methods {
            display: grid;
            grid-template-columns: repeat(4, 1fr);
            gap: 12px;
            margin-bottom: 28px;
        }

        .method-tab {
            border: 2px solid var(--border);
            border-radius: 12px;
            padding: 16px 10px;
            text-align: center;
            cursor: pointer;
            transition: all 0.2s;
            background: var(--bg);
        }

        .method-tab:hover { border-color: var(--primary); }
        .method-tab.active {
            border-color: var(--primary);
            background: #ede9fe;
        }

        .method-tab .method-icon { font-size: 28px; margin-bottom: 6px; }
        .method-tab .method-name {
            font-size: 12px; font-weight: 700; color: var(--text); }

        .payment-form { display:none; }
        .payment-form.active { display:block; }

        .form-group { margin-bottom:20px; }

        .form-group label {
            display:block; font-size:12px; font-weight:700;
            color:var(--text-light); margin-bottom:6px;
            text-transform:uppercase; letter-spacing:0.5px;
        }

        .form-group input, .form-group select {
            width:100%; padding:13px 16px;
            border:2px solid var(--border); border-radius:10px;
            font-size:15px; color:var(--text); outline:none;
            transition:all 0.2s;
        }

        .form-group input:focus, .form-group select:focus {
            border-color:var(--primary);
            box-shadow: 0 0 0 3px rgba(108,99,255,0.1);
        }

        .form-row { display:grid; grid-template-columns:1fr 1fr; gap:16px; }

        .info-box {
            background: #f0f4ff;
            border: 2px solid #c7d2fe;
            border-radius: 12px;
            padding: 24px;
            text-align: center;
        }

        .info-box .info-icon { font-size:40px; margin-bottom:10px; }
        .info-box p { font-size:14px; color:var(--text-light); line-height:1.6; }

        /* Coupon Section */
        .coupon-section {
            background: #fefce8;
            border: 2px solid #fde047;
            border-radius: 12px;
            padding: 20px;
            margin-bottom: 20px;
        }

        .coupon-section h4 {
            font-size: 14px;
            font-weight: 700;
            color: #854d0e;
            margin-bottom: 12px;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .coupon-input-row {
            display: flex;
            gap: 10px;
        }

        .coupon-input {
            flex: 1;
            padding: 11px 16px;
            border: 2px solid #fde047;
            border-radius: 10px;
            font-size: 15px;
            font-weight: 700;
            letter-spacing: 2px;
            color: var(--text);
            outline: none;
            background: white;
            text-transform: uppercase;
        }

        .coupon-input:focus { border-color: #d97706; }

        .btn-apply-coupon {
            background: #d97706;
            color: white;
            border: none;
            padding: 11px 20px;
            border-radius: 10px;
            font-size: 14px;
            font-weight: 700;
            cursor: pointer;
            transition: all 0.2s;
        }

        .btn-apply-coupon:hover { background: #b45309; }

        .coupon-result {
            margin-top: 10px;
            font-size: 13px;
            font-weight: 600;
            display: none;
        }

        .coupon-result.success { color: #15803d; }
        .coupon-result.error { color: #dc2626; }

        .security-badge {
            display: flex;
            align-items: center;
            gap: 8px;
            background: #f0fdf4;
            border: 1px solid #bbf7d0;
            border-radius: 10px;
            padding: 12px 16px;
            margin-top: 20px;
            font-size: 13px;
            color: #15803d;
            font-weight: 500;
        }

        /* Summary Card */
        .summary-card {
            background: white;
            border-radius: 16px;
            padding: 24px;
            box-shadow: var(--shadow);
            position: sticky;
            top: 20px;
        }

        .summary-card h3 {
            font-size: 18px;
            font-weight: 800;
            color: var(--dark);
            margin-bottom: 20px;
            padding-bottom: 12px;
            border-bottom: 2px solid var(--bg);
        }

        .summary-row {
            display: flex;
            justify-content: space-between;
            margin-bottom: 12px;
            font-size: 14px;
        }

        .summary-row .s-label { color: var(--text-light); }
        .summary-row .s-value { font-weight: 600; color: var(--text); }

        .discount-row {
            display: flex;
            justify-content: space-between;
            margin-bottom: 12px;
            font-size: 14px;
            color: #15803d;
            display: none;
        }

        .discount-row .d-value { font-weight: 700; }

        .total-row {
            display: flex;
            justify-content: space-between;
            padding-top: 12px;
            border-top: 2px solid var(--bg);
            margin-top: 8px;
        }

        .total-row .t-label { font-size:16px; font-weight:800; color:var(--dark); }
        .total-row .t-value { font-size:24px; font-weight:800; color:var(--primary); }

        .btn-pay {
            width: 100%;
            background: linear-gradient(135deg, #15803d, #16a34a);
            color: white;
            border: none;
            padding: 16px;
            border-radius: 12px;
            font-size: 17px;
            font-weight: 800;
            cursor: pointer;
            margin-top: 20px;
            transition: all 0.3s;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
        }

        .btn-pay:hover {
            transform: translateY(-2px);
            box-shadow: 0 8px 25px rgba(21,128,61,0.4);
        }

        .alert {
            padding: 12px 16px;
            border-radius: 10px;
            font-size: 14px;
            font-weight: 500;
            margin-bottom: 20px;
            background: #fef2f2;
            color: #991b1b;
            border-left: 4px solid #ef4444;
            display: flex;
            align-items: center;
            gap: 8px;
        }

        .footer {
            background: var(--dark);
            color: rgba(255,255,255,0.5);
            text-align: center;
            padding: 20px;
            font-size: 14px;
            margin-top: 40px;
        }
    </style>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/assets/css/premium-dark.css"/>
    <script src="${pageContext.request.contextPath}/assets/js/theme-toggle.js" defer></script>
</head>
<body>

<nav class="navbar">
    <a href="${pageContext.request.contextPath}/HomeServlet" class="logo">
        <i class="fas fa-bus"></i> Bus<span>Book</span>
    </a>
    <div class="nav-links">
        <a href="${pageContext.request.contextPath}/HomeServlet">Home</a>
        <a href="${pageContext.request.contextPath}/BookingServlet?action=myBookings">
            My Bookings</a>
        <a href="${pageContext.request.contextPath}/UserServlet?action=logout"
           class="btn-logout">Logout</a>
    </div>
</nav>

<!-- Progress Bar -->
<div class="progress-bar">
    <div class="step done">
        <div class="step-number">✓</div> Select Seats
    </div>
    <div class="step-divider done"></div>
    <div class="step done">
        <div class="step-number">✓</div> Passenger Details
    </div>
    <div class="step-divider done"></div>
    <div class="step active">
        <div class="step-number">3</div> Payment
    </div>
    <div class="step-divider"></div>
    <div class="step">
        <div class="step-number">4</div> Confirmation
    </div>
</div>

<form action="${pageContext.request.contextPath}/PaymentServlet" method="post"
      id="paymentForm">
    <input type="hidden" name="action" value="processPayment"/>
    <input type="hidden" name="paymentMethod" id="paymentMethodInput"
           value="Credit Card"/>
    <input type="hidden" name="cardNumber" id="cardNumberInput" value=""/>
    <input type="hidden" name="finalAmount" id="finalAmountInput"
           value="${totalAmount}"/>
    <input type="hidden" name="couponCode" id="couponCodeInput" value=""/>

    <div class="container">

        <div class="payment-card">
            <h3><i class="fas fa-credit-card"
                   style="color:var(--primary)"></i> Payment Details</h3>

            <c:if test="${not empty errorMessage}">
                <div class="alert">
                    <i class="fas fa-exclamation-circle"></i>
                    ${errorMessage}
                </div>
            </c:if>

            <!-- Payment Methods -->
            <div class="payment-methods">
                <div class="method-tab active"
                     onclick="selectMethod('Credit Card', this)">
                    <div class="method-icon">💳</div>
                    <div class="method-name">Credit Card</div>
                </div>
                <div class="method-tab"
                     onclick="selectMethod('Debit Card', this)">
                    <div class="method-icon">🏧</div>
                    <div class="method-name">Debit Card</div>
                </div>
                <div class="method-tab"
                     onclick="selectMethod('UPI', this)">
                    <div class="method-icon">📱</div>
                    <div class="method-name">UPI</div>
                </div>
                <div class="method-tab"
                     onclick="selectMethod('Net Banking', this)">
                    <div class="method-icon">🏦</div>
                    <div class="method-name">Net Banking</div>
                </div>
            </div>

            <!-- Credit Card Form -->
            <div class="payment-form active" id="form-Credit Card">
                <div class="form-group">
                    <label>Card Number</label>
                    <input type="text" id="creditCardNumber"
                           placeholder="1234 5678 9012 3456"
                           maxlength="19"
                           oninput="formatCardNumber(this)"/>
                </div>
                <div class="form-group">
                    <label>Card Holder Name</label>
                    <input type="text" placeholder="Name on card"/>
                </div>
                <div class="form-row">
                    <div class="form-group">
                        <label>Expiry Date</label>
                        <input type="text" placeholder="MM/YY" maxlength="5"/>
                    </div>
                    <div class="form-group">
                        <label>CVV</label>
                        <input type="password" placeholder="***" maxlength="3"/>
                    </div>
                </div>
            </div>

            <!-- Debit Card Form -->
            <div class="payment-form" id="form-Debit Card">
                <div class="form-group">
                    <label>Card Number</label>
                    <input type="text" id="debitCardNumber"
                           placeholder="1234 5678 9012 3456"
                           maxlength="19"
                           oninput="formatCardNumber(this)"/>
                </div>
                <div class="form-group">
                    <label>Card Holder Name</label>
                    <input type="text" placeholder="Name on card"/>
                </div>
                <div class="form-row">
                    <div class="form-group">
                        <label>Expiry Date</label>
                        <input type="text" placeholder="MM/YY" maxlength="5"/>
                    </div>
                    <div class="form-group">
                        <label>CVV</label>
                        <input type="password" placeholder="***" maxlength="3"/>
                    </div>
                </div>
            </div>

            <!-- UPI Form -->
            <div class="payment-form" id="form-UPI">
                <div class="info-box">
                    <div class="info-icon">📱</div>
                    <p>Enter your UPI ID to complete payment</p>
                </div>
                <div class="form-group" style="margin-top:16px;">
                    <label>UPI ID</label>
                    <input type="text" placeholder="yourname@upi"/>
                </div>
            </div>

            <!-- Net Banking Form -->
            <div class="payment-form" id="form-Net Banking">
                <div class="info-box">
                    <div class="info-icon">🏦</div>
                    <p>Select your bank to proceed</p>
                </div>
                <div class="form-group" style="margin-top:16px;">
                    <label>Select Bank</label>
                    <select>
                        <option>State Bank of India</option>
                        <option>HDFC Bank</option>
                        <option>ICICI Bank</option>
                        <option>Axis Bank</option>
                        <option>Kotak Mahindra Bank</option>
                    </select>
                </div>
            </div>

            <!-- Coupon Section -->
            <div class="coupon-section">
                <h4>
                    <i class="fas fa-tag"></i>
                    Have a Coupon Code?
                </h4>
                <div class="form-group" style="margin-bottom:10px;">
                    <label style="color:#854d0e;">Available Coupons</label>
                    <select id="couponSelect" onchange="onCouponSelect(this.value)">
                        <option value="">-- Select a coupon --</option>
                        <c:forEach var="coupon" items="${couponList}">
                            <option value="${coupon.couponCode}">
                                ${coupon.couponCode} - ${coupon.discountPercent}% OFF
                                (max ₹${coupon.maxDiscount})
                            </option>
                        </c:forEach>
                    </select>
                </div>
                <div class="coupon-input-row">
                    <input type="text" class="coupon-input"
                           id="couponCodeField"
                           placeholder="ENTER CODE"/>
                    <button type="button" class="btn-apply-coupon"
                            onclick="applyCoupon()">
                        Apply
                    </button>
                </div>
                <div class="coupon-result" id="couponResult"></div>
            </div>

            <div class="security-badge">
                <i class="fas fa-lock"></i>
                Your payment is 100% secure and encrypted
            </div>
        </div>

        <!-- Summary -->
        <div class="summary-card">
            <h3>📋 Order Summary</h3>

            <div class="summary-row">
                <span class="s-label">Route</span>
                <span class="s-value">
                    ${booking.source} → ${booking.destination}
                </span>
            </div>
            <div class="summary-row">
                <span class="s-label">Date</span>
                <span class="s-value">${booking.travelDate}</span>
            </div>
            <div class="summary-row">
                <span class="s-label">Bus</span>
                <span class="s-value">${booking.busName}</span>
            </div>
            <div class="summary-row">
                <span class="s-label">Passengers</span>
                <span class="s-value">${booking.totalPassengers}</span>
            </div>
            <div class="summary-row">
                <span class="s-label">Base Fare</span>
                <span class="s-value">₹${totalAmount}</span>
            </div>

            <div class="discount-row" id="discountRow">
                <span>Coupon Discount</span>
                <span class="d-value" id="discountAmount">-₹0</span>
            </div>

            <div class="total-row">
                <span class="t-label">Total</span>
                <span class="t-value" id="displayTotal">
                    ₹${totalAmount}
                </span>
            </div>

            <button type="submit" class="btn-pay" id="payBtn">
                <i class="fas fa-lock"></i>
                Pay ₹<span id="payBtnAmount">${totalAmount}</span>
            </button>
        </div>

    </div>
</form>

<div class="footer">
    <p>© 2024 <strong style="color:var(--primary)">BusBook</strong>.
       All rights reserved.</p>
</div>

<script>
    const baseAmount = Number('${totalAmount}') || 0;
    let discountAmount = 0;

    function selectMethod(method, tab) {
        document.querySelectorAll('.method-tab')
                .forEach(t => t.classList.remove('active'));
        tab.classList.add('active');
        document.querySelectorAll('.payment-form')
                .forEach(f => f.classList.remove('active'));
        document.getElementById('form-' + method).classList.add('active');
        document.getElementById('paymentMethodInput').value = method;
    }

    function formatCardNumber(input) {
        let value = input.value.replace(/\D/g, '');
        value = value.replace(/(.{4})/g, '$1 ').trim();
        input.value = value;
    }

    async function applyCoupon() {
        const code = document.getElementById('couponCodeField').value.trim();
        if (!code) return;

        const resultEl = document.getElementById('couponResult');
        resultEl.style.display = 'block';
        resultEl.textContent = 'Checking coupon...';
        resultEl.className = 'coupon-result';

        try {
            const response = await fetch(
                '${pageContext.request.contextPath}/CouponServlet', {
                method: 'POST',
                headers: {'Content-Type': 'application/x-www-form-urlencoded'},
                body: 'action=validate&code=' + encodeURIComponent(code) +
                      '&amount=' + encodeURIComponent(baseAmount)
            });

            const data = await response.json();

            if (data.valid) {
                discountAmount = data.discount;
                const finalAmt = data.finalAmount;

                document.getElementById('discountRow').style.display = 'flex';
                document.getElementById('discountAmount').textContent =
                    '-₹' + discountAmount.toFixed(2);
                document.getElementById('displayTotal').textContent =
                    '₹' + finalAmt.toFixed(2);
                document.getElementById('payBtnAmount').textContent =
                    finalAmt.toFixed(2);
                document.getElementById('finalAmountInput').value = finalAmt;
                document.getElementById('couponCodeInput').value = code;

                resultEl.className = 'coupon-result success';
                resultEl.textContent = '✅ ' + data.message;
            } else {
                resultEl.className = 'coupon-result error';
                resultEl.textContent = '❌ ' + data.message;
            }
        } catch (e) {
            resultEl.className = 'coupon-result error';
            resultEl.textContent = '❌ Error applying coupon';
        }
    }

    function onCouponSelect(code) {
        const field = document.getElementById('couponCodeField');
        field.value = code ? code.toUpperCase() : '';
    }

    document.getElementById('paymentForm').addEventListener('submit', function () {
        const method = document.getElementById('paymentMethodInput').value;
        const cardInput = method === 'Debit Card'
            ? document.getElementById('debitCardNumber')
            : document.getElementById('creditCardNumber');
        document.getElementById('cardNumberInput').value = cardInput
            ? cardInput.value
            : '';
    });
</script>

</body>
</html>