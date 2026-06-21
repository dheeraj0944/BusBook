<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>My Profile — BusBook</title>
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
            --shadow: 0 4px 20px rgba(108,99,255,0.1);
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
            padding:8px 14px; border-radius:8px;
            font-size:14px; margin-left:4px; transition:all 0.2s;
        }

        .nav-links a:hover { color:white; background:rgba(255,255,255,0.1); }
        .btn-logout { background:var(--primary)!important;
                      color:white!important; border-radius:20px!important; }

        .container {
            max-width: 900px;
            margin: 40px auto;
            padding: 0 20px;
            flex: 1;
            width: 100%;
        }

        /* Profile Header */
        .profile-header {
            background: linear-gradient(135deg, var(--dark), #0f3460);
            border-radius: 20px;
            padding: 40px;
            display: flex;
            align-items: center;
            gap: 32px;
            margin-bottom: 28px;
            position: relative;
            overflow: hidden;
        }

        .profile-header::before {
            content: '';
            position: absolute;
            width: 300px;
            height: 300px;
            background: radial-gradient(circle,
                rgba(108,99,255,0.3) 0%, transparent 70%);
            top: -100px;
            right: -50px;
            border-radius: 50%;
        }

        .avatar {
            width: 90px;
            height: 90px;
            border-radius: 50%;
            background: linear-gradient(135deg, var(--primary), #a855f7);
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 36px;
            font-weight: 800;
            color: white;
            border: 4px solid rgba(255,255,255,0.2);
            flex-shrink: 0;
            z-index: 1;
        }

        .profile-info { z-index: 1; }

        .profile-name {
            font-size: 28px;
            font-weight: 800;
            color: white;
            margin-bottom: 8px;
        }

        .profile-detail {
            display: flex;
            align-items: center;
            gap: 8px;
            color: rgba(255,255,255,0.7);
            font-size: 14px;
            margin-bottom: 4px;
        }

        .profile-detail i { color: var(--primary); width: 16px; }

        .member-badge {
            display: inline-flex;
            align-items: center;
            gap: 6px;
            background: rgba(108,99,255,0.3);
            border: 1px solid rgba(108,99,255,0.5);
            color: #a78bfa;
            padding: 6px 14px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
            margin-top: 10px;
        }

        /* Tabs */
        .tabs {
            display: flex;
            gap: 4px;
            background: white;
            border-radius: 14px;
            padding: 6px;
            box-shadow: var(--shadow);
            margin-bottom: 24px;
        }

        .tab-btn {
            flex: 1;
            padding: 12px;
            border: none;
            background: transparent;
            border-radius: 10px;
            font-size: 14px;
            font-weight: 600;
            color: var(--text-light);
            cursor: pointer;
            transition: all 0.2s;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
        }

        .tab-btn.active {
            background: var(--primary);
            color: white;
            box-shadow: 0 4px 12px rgba(108,99,255,0.3);
        }

        .tab-btn:hover:not(.active) {
            background: var(--bg);
            color: var(--text);
        }

        .tab-content { display: none; }
        .tab-content.active { display: block; }

        /* Form Card */
        .form-card {
            background: white;
            border-radius: 16px;
            padding: 32px;
            box-shadow: var(--shadow);
        }

        .form-card h3 {
            font-size: 18px;
            font-weight: 800;
            color: var(--dark);
            margin-bottom: 24px;
            padding-bottom: 16px;
            border-bottom: 2px solid var(--bg);
            display: flex;
            align-items: center;
            gap: 10px;
        }

        .form-group { margin-bottom: 20px; }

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
            border-radius: 10px;
            font-size: 15px;
            color: var(--text);
            outline: none;
            transition: all 0.2s;
        }

        .form-group input:focus {
            border-color: var(--primary);
            box-shadow: 0 0 0 3px rgba(108,99,255,0.1);
        }

        .form-group input:disabled {
            background: var(--bg);
            color: var(--text-light);
            cursor: not-allowed;
        }

        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 16px;
        }

        .btn-save {
            background: linear-gradient(135deg, var(--primary), var(--primary-dark));
            color: white;
            border: none;
            padding: 13px 32px;
            border-radius: 10px;
            font-size: 15px;
            font-weight: 700;
            cursor: pointer;
            transition: all 0.2s;
            display: inline-flex;
            align-items: center;
            gap: 8px;
        }

        .btn-save:hover {
            transform: translateY(-2px);
            box-shadow: 0 6px 20px rgba(108,99,255,0.3);
        }

        .strength-bar {
            height: 4px;
            border-radius: 2px;
            background: var(--border);
            margin-top: 8px;
            transition: all 0.3s;
        }

        .strength-weak { background: #ef4444; width: 33%; }
        .strength-medium { background: #f59e0b; width: 66%; }
        .strength-strong { background: #22c55e; width: 100%; }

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
        <a href="${pageContext.request.contextPath}/HomeServlet">
            <i class="fas fa-home"></i> Home</a>
        <a href="${pageContext.request.contextPath}/BookingServlet?action=myBookings">
            <i class="fas fa-ticket-alt"></i> My Bookings</a>
        <a href="${pageContext.request.contextPath}/UserServlet?action=logout"
           class="btn-logout">
            <i class="fas fa-sign-out-alt"></i> Logout</a>
    </div>
</nav>

<div class="container">

    <!-- Profile Header -->
    <div class="profile-header">
        <div class="avatar" id="profileAvatar">
            ${user.fullName.substring(0,1).toUpperCase()}
        </div>
        <div class="profile-info">
            <div class="profile-name">${user.fullName}</div>
            <div class="profile-detail">
                <i class="fas fa-envelope"></i> ${user.email}
            </div>
            <div class="profile-detail">
                <i class="fas fa-phone"></i> ${user.phone}
            </div>
            <div class="member-badge">
                <i class="fas fa-star"></i>
                Member since ${user.createdAt}
            </div>
        </div>
    </div>

    <div class="form-card" style="margin-bottom:18px;">
        <h3 style="margin-bottom:10px;">
            <i class="fas fa-chart-line" style="color:var(--primary)"></i>
            Profile completeness
        </h3>
        <div class="section-subtitle" id="profileProgressText">Calculating...</div>
        <div style="height:10px;border-radius:999px;background:rgba(148,163,184,0.25);margin-top:12px;overflow:hidden;border:1px solid var(--border);">
            <div id="profileProgressBar" style="height:100%;width:0%;background:linear-gradient(135deg,var(--primary),#28d7a1);"></div>
        </div>
        <div style="display:flex;justify-content:space-between;gap:12px;margin-top:14px;flex-wrap:wrap;">
            <label class="btn-save" style="margin:0;cursor:pointer;">
                <i class="fas fa-camera"></i> Update profile photo
                <input type="file" id="profilePicInput" accept="image/*" style="display:none;"/>
            </label>
            <button type="button" class="btn-save" id="removeProfilePicBtn" style="background:transparent;border:2px solid var(--border);color:var(--text) !important;box-shadow:none;">
                <i class="fas fa-trash"></i> Remove photo
            </button>
        </div>
    </div>

    <!-- Alerts -->
    <c:if test="${not empty successMessage}">
        <div class="alert alert-success">
            <i class="fas fa-check-circle"></i> ${successMessage}
        </div>
    </c:if>
    <c:if test="${not empty errorMessage}">
        <div class="alert alert-error">
            <i class="fas fa-exclamation-circle"></i> ${errorMessage}
        </div>
    </c:if>

    <!-- Tabs -->
    <div class="tabs">
        <button class="tab-btn active"
                onclick="showTab('editProfile', this)">
            <i class="fas fa-edit"></i> Edit Profile
        </button>
        <button class="tab-btn"
                onclick="showTab('changePassword', this)">
            <i class="fas fa-lock"></i> Change Password
        </button>
    </div>

    <!-- Tab 1 — Edit Profile -->
    <div class="tab-content active" id="editProfile">
        <div class="form-card">
            <h3>
                <i class="fas fa-user-edit"
                   style="color:var(--primary)"></i>
                Edit Profile Information
            </h3>
            <p class="section-subtitle" style="margin-top:-6px;margin-bottom:18px;">
                Add a few more details so your bookings are faster and support can reach you easily.
            </p>
            <form action="${pageContext.request.contextPath}/UserServlet"
                  method="post">
                <input type="hidden" name="action" value="updateProfile"/>

                <div class="form-group">
                    <label>Full Name</label>
                    <div class="input-wrapper">
                        <i class="fas fa-user"></i>
                        <input type="text" name="fullName"
                               value="${user.fullName}" required/>
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label>Email Address</label>
                        <div class="input-wrapper">
                            <i class="fas fa-envelope"></i>
                            <input type="email" name="email"
                                   value="${user.email}" required/>
                        </div>
                    </div>
                    <div class="form-group">
                        <label>Phone Number</label>
                        <div class="input-wrapper">
                            <i class="fas fa-phone"></i>
                            <input type="tel" name="phone"
                                   value="${user.phone}"
                                   required pattern="[0-9]{10}"/>
                        </div>
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label>Gender (optional)</label>
                        <div class="input-wrapper">
                            <i class="fas fa-venus-mars"></i>
                            <select id="profileGender">
                                <option value="">Prefer not to say</option>
                                <option value="Male">Male</option>
                                <option value="Female">Female</option>
                                <option value="Other">Other</option>
                            </select>
                        </div>
                    </div>
                    <div class="form-group">
                        <label>Date of Birth (optional)</label>
                        <div class="input-wrapper">
                            <i class="fas fa-birthday-cake"></i>
                            <input type="date" id="profileDob"/>
                        </div>
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label>Emergency Contact Name (optional)</label>
                        <div class="input-wrapper">
                            <i class="fas fa-user-shield"></i>
                            <input type="text" id="profileEmergencyName"
                                   placeholder="Contact person"/>
                        </div>
                    </div>
                    <div class="form-group">
                        <label>Emergency Contact Phone (optional)</label>
                        <div class="input-wrapper">
                            <i class="fas fa-phone-alt"></i>
                            <input type="tel" id="profileEmergencyPhone"
                                   placeholder="10-digit phone"
                                   pattern="[0-9]{10}"/>
                        </div>
                    </div>
                </div>

                <div class="form-group">
                    <label>Address (optional)</label>
                    <div class="input-wrapper">
                        <i class="fas fa-location-dot"></i>
                        <input type="text" id="profileAddress"
                               placeholder="House no, street, city"/>
                    </div>
                </div>

                <div class="form-group">
                    <label>Member Since</label>
                    <div class="input-wrapper">
                        <i class="fas fa-calendar"></i>
                        <input type="text" value="${user.createdAt}"
                               disabled/>
                    </div>
                </div>

                <button type="submit" class="btn-save">
                    <i class="fas fa-save"></i> Save Changes
                </button>
            </form>
        </div>
    </div>

    <!-- Tab 2 — Change Password -->
    <div class="tab-content" id="changePassword">
        <div class="form-card">
            <h3>
                <i class="fas fa-lock"
                   style="color:var(--primary)"></i>
                Change Password
            </h3>
            <form action="${pageContext.request.contextPath}/UserServlet"
                  method="post">
                <input type="hidden" name="action" value="updatePassword"/>

                <div class="form-group">
                    <label>Current Password</label>
                    <div class="input-wrapper">
                        <i class="fas fa-lock"></i>
                        <input type="password" name="currentPassword"
                               placeholder="Enter current password"
                               required/>
                    </div>
                </div>

                <div class="form-group">
                    <label>New Password</label>
                    <div class="input-wrapper">
                        <i class="fas fa-key"></i>
                        <input type="password" name="newPassword"
                               placeholder="Enter new password"
                               required minlength="6"
                               id="newPassword"
                               oninput="checkStrength(this.value)"/>
                    </div>
                    <div class="strength-bar" id="strengthBar"></div>
                </div>

                <div class="form-group">
                    <label>Confirm New Password</label>
                    <div class="input-wrapper">
                        <i class="fas fa-key"></i>
                        <input type="password" name="confirmNewPassword"
                               placeholder="Confirm new password"
                               required id="confirmNewPassword"/>
                    </div>
                </div>

                <button type="submit" class="btn-save"
                        onclick="return validatePassword()">
                    <i class="fas fa-shield-alt"></i> Update Password
                </button>
            </form>
        </div>
    </div>

</div>

<div class="footer">
    <p>© 2024 <strong style="color:var(--primary)">BusBook</strong>.
       All rights reserved.</p>
</div>

<script>
function showTab(tabId, btn) {
    document.querySelectorAll('.tab-content')
            .forEach(t => t.classList.remove('active'));
    document.querySelectorAll('.tab-btn')
            .forEach(b => b.classList.remove('active'));
    document.getElementById(tabId).classList.add('active');
    btn.classList.add('active');
}

function checkStrength(password) {
    const bar = document.getElementById('strengthBar');
    bar.className = 'strength-bar';
    if (password.length === 0) return;
    if (password.length < 6) bar.classList.add('strength-weak');
    else if (password.length < 10) bar.classList.add('strength-medium');
    else bar.classList.add('strength-strong');
}

function validatePassword() {
    const p = document.getElementById('newPassword').value;
    const c = document.getElementById('confirmNewPassword').value;
    if (p !== c) { alert('Passwords do not match!'); return false; }
    return true;
}

// Store extra profile info locally (doesn't require DB changes)
(function initLocalProfileExtras(){
    const key = 'busbook_profile_extras';
    const fields = {
        profileGender: 'gender',
        profileDob: 'dob',
        profileEmergencyName: 'emergencyName',
        profileEmergencyPhone: 'emergencyPhone',
        profileAddress: 'address'
    };

    function load() {
        try { return JSON.parse(localStorage.getItem(key) || '{}'); }
        catch { return {}; }
    }

    function save(next) {
        localStorage.setItem(key, JSON.stringify(next));
    }

    const data = load();
    Object.keys(fields).forEach(id => {
        const el = document.getElementById(id);
        if (!el) return;
        const prop = fields[id];
        if (data[prop]) el.value = data[prop];
        el.addEventListener('input', () => {
            const current = load();
            current[prop] = el.value;
            save(current);
        });
    });
})();

// Profile picture + completeness progress (local-only; does not require DB change)
(function initProfileProgressAndAvatar(){
    const avatarKey = 'busbook_profile_avatar';
    const extrasKey = 'busbook_profile_extras';

    function loadExtras() {
        try { return JSON.parse(localStorage.getItem(extrasKey) || '{}'); }
        catch { return {}; }
    }

    function calc() {
        const extras = loadExtras();
        // base fields exist in DB
        const base = {
            fullName: String('${user.fullName}' || '').trim(),
            email: String('${user.email}' || '').trim(),
            phone: String('${user.phone}' || '').trim()
        };

        const fields = [
            !!base.fullName,
            !!base.email,
            !!base.phone,
            !!(extras.gender || '').trim(),
            !!(extras.dob || '').trim(),
            !!(extras.emergencyName || '').trim(),
            !!(extras.emergencyPhone || '').trim(),
            !!(extras.address || '').trim(),
            !!(localStorage.getItem(avatarKey) || '').trim()
        ];

        const done = fields.filter(Boolean).length;
        const total = fields.length;
        const pct = Math.round((done / total) * 100);
        return { done, total, pct };
    }

    function renderProgress() {
        const { done, total, pct } = calc();
        const bar = document.getElementById('profileProgressBar');
        const text = document.getElementById('profileProgressText');
        if (bar) bar.style.width = pct + '%';
        if (text) text.textContent = `${pct}% complete (${done}/${total} fields)`;
    }

    function renderAvatar() {
        const avatar = document.getElementById('profileAvatar');
        if (!avatar) return;
        const imgData = localStorage.getItem(avatarKey);
        if (!imgData) return;
        avatar.style.background = 'transparent';
        avatar.style.padding = '0';
        avatar.style.overflow = 'hidden';
        avatar.innerHTML = `<img src="${imgData}" alt="Profile photo" style="width:100%;height:100%;object-fit:cover;display:block;"/>`;
    }

    function setAvatar(dataUrl) {
        localStorage.setItem(avatarKey, dataUrl);
        renderAvatar();
        renderProgress();
    }

    function clearAvatar() {
        localStorage.removeItem(avatarKey);
        const avatar = document.getElementById('profileAvatar');
        if (avatar) {
            avatar.removeAttribute('style');
            avatar.textContent = String('${user.fullName}'.substring(0,1).toUpperCase());
        }
        renderProgress();
    }

    renderAvatar();
    renderProgress();

    const input = document.getElementById('profilePicInput');
    if (input) {
        input.addEventListener('change', () => {
            const file = input.files && input.files[0];
            if (!file) return;
            const reader = new FileReader();
            reader.onload = () => setAvatar(String(reader.result || ''));
            reader.readAsDataURL(file);
        });
    }

    const removeBtn = document.getElementById('removeProfilePicBtn');
    if (removeBtn) removeBtn.addEventListener('click', clearAvatar);

    window.addEventListener('storage', (e) => {
        if (e.key === extrasKey || e.key === avatarKey) {
            renderAvatar();
            renderProgress();
        }
    });
})();
</script>

</body>
</html>