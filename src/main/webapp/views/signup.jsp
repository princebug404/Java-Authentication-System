<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sign Up - Zilch Auth</title>
    <!-- Modern font -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">

    <style>
        /* ==========================================================================
           EXACT SAME CSS VARIABLES FROM LOGIN & LANDING PAGES
           ========================================================================== */
        :root {
            --primary: #0284c7; /* Teal/Blue */
            --primary-hover: #0369a1;
            --primary-light: #e0f2fe;
            --bg-gradient-1: #f8fafc;
            --bg-gradient-2: #e2e8f0;
            --card-bg: #ffffff;
            --text-main: #0f172a;
            --text-muted: #64748b;
            --border: #cbd5e1;
            --input-bg: #f8fafc;
            --error-bg: #fef2f2;
            --error-text: #ef4444;
            --success-bg: #f0fdf4;
            --success-text: #16a34a;
        }

        /* Reset and Base Styles */
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
        }

        body {
            font-family: 'Inter', sans-serif;
            background: linear-gradient(135deg, var(--bg-gradient-1) 0%, var(--bg-gradient-2) 100%);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
            color: var(--text-main);
            padding: 40px 20px; /* Added padding for scrolling on smaller devices */
        }

        /* Layout */
        .auth-wrapper {
            width: 100%;
            max-width: 480px; /* Slightly wider than login for the longer form */
            animation: fadeIn 0.4s ease-out;
        }

        @keyframes fadeIn {
            from { opacity: 0; transform: translateY(10px); }
            to { opacity: 1; transform: translateY(0); }
        }

        .auth-card {
            background: var(--card-bg);
            border-radius: 16px;
            padding: 40px;
            box-shadow: 0 10px 25px -5px rgba(0, 0, 0, 0.05), 0 8px 10px -6px rgba(0, 0, 0, 0.01);
        }

        /* Header */
        .auth-header {
            text-align: center;
            margin-bottom: 32px;
        }

        .logo-container {
            display: inline-flex;
            align-items: center;
            justify-content: center;
            width: 48px;
            height: 48px;
            background-color: var(--primary-light);
            border-radius: 12px;
            margin-bottom: 16px;
        }

        .logo-container svg {
            width: 24px;
            height: 24px;
            color: var(--primary);
        }

        .auth-header h1 {
            font-size: 24px;
            font-weight: 700;
            margin-bottom: 8px;
            color: var(--text-main);
        }

        .auth-header p {
            font-size: 14px;
            color: var(--text-muted);
        }

        /* Alerts (Placeholder for JSP errors/success) */
        .alert {
            padding: 12px 16px;
            border-radius: 8px;
            font-size: 14px;
            margin-bottom: 24px;
            display: block; /* Change to 'block' in JSP when error/success exists */
        }

        .alert.error {
            background-color: var(--error-bg);
            color: var(--error-text);
            border: 1px solid #fecaca;
        }

        .alert.success {
            background-color: var(--success-bg);
            color: var(--success-text);
            border: 1px solid #bbf7d0;
        }

        /* Form Controls */
        .form-row {
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 16px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            font-size: 14px;
            font-weight: 500;
            margin-bottom: 8px;
            color: var(--text-main);
        }

        .input-wrapper {
            position: relative;
            display: flex;
            align-items: center;
        }

        .input-wrapper > svg:first-child {
            position: absolute;
            left: 14px;
            width: 18px;
            height: 18px;
            color: var(--text-muted);
            transition: color 0.2s;
            pointer-events: none;
        }

        .input-wrapper input {
            width: 100%;
            padding: 12px 14px 12px 40px;
            border: 1px solid var(--border);
            border-radius: 8px;
            background-color: var(--input-bg);
            font-size: 14px;
            color: var(--text-main);
            transition: all 0.2s ease;
            outline: none;
            font-family: inherit;
        }

        .input-wrapper input:focus {
            border-color: var(--primary);
            background-color: var(--card-bg);
            box-shadow: 0 0 0 3px rgba(2, 132, 199, 0.15);
        }

        .input-wrapper input:focus + svg,
        .input-wrapper input:not(:placeholder-shown) + svg {
            color: var(--primary);
        }

        .toggle-password {
            position: absolute;
            right: 14px;
            cursor: pointer;
            background: none;
            border: none;
            padding: 0;
            display: flex;
            color: var(--text-muted);
            transition: color 0.2s;
        }

        .toggle-password:hover {
            color: var(--text-main);
        }

        /* Password Strength Meter */
        .password-strength-container {
            margin-top: 8px;
        }

        .password-strength-bars {
            display: flex;
            gap: 6px;
            height: 4px;
        }

        .strength-bar {
            flex: 1;
            background-color: var(--border);
            border-radius: 2px;
            transition: background-color 0.3s ease;
        }

        .password-strength-text {
            font-size: 12px;
            color: var(--text-muted);
            margin-top: 6px;
            text-align: right;
            font-weight: 500;
        }

        /* Checkbox Options */
        .terms-row {
            margin: 24px 0;
        }

        .checkbox-label {
            display: flex;
            align-items: flex-start;
            gap: 10px;
            cursor: pointer;
            font-size: 14px;
            color: var(--text-muted);
            line-height: 1.5;
        }

        .checkbox-label input[type="checkbox"] {
            margin-top: 2px;
            width: 16px;
            height: 16px;
            border-radius: 4px;
            border: 1px solid var(--border);
            accent-color: var(--primary);
            cursor: pointer;
            flex-shrink: 0;
        }

        .checkbox-label a {
            color: var(--primary);
            text-decoration: none;
            font-weight: 500;
        }

        .checkbox-label a:hover {
            text-decoration: underline;
        }

        /* Buttons (Exact match to Login) */
        .btn {
            width: 100%;
            padding: 12px;
            border-radius: 8px;
            font-size: 15px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.2s ease;
            font-family: inherit;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
        }

        .btn-primary {
            background-color: var(--primary);
            color: white;
            border: none;
            box-shadow: 0 4px 6px -1px rgba(2, 132, 199, 0.2);
        }

        .btn-primary:hover {
            background-color: var(--primary-hover);
            transform: translateY(-1px);
            box-shadow: 0 6px 8px -1px rgba(2, 132, 199, 0.3);
        }

        .btn-primary:active {
            transform: translateY(0);
        }

        .btn-social {
            background-color: var(--card-bg);
            color: var(--text-main);
            border: 1px solid var(--border);
        }

        .btn-social:hover {
            background-color: var(--bg-gradient-1);
        }

        /* Divider */
        .divider {
            display: flex;
            align-items: center;
            text-align: center;
            margin: 24px 0;
            color: var(--text-muted);
            font-size: 12px;
            font-weight: 500;
        }

        .divider::before, .divider::after {
            content: '';
            flex: 1;
            border-bottom: 1px solid var(--border);
        }

        .divider span {
            padding: 0 16px;
        }

        /* Footer */
        .auth-footer {
            text-align: center;
            margin-top: 32px;
            font-size: 14px;
            color: var(--text-muted);
        }

        .auth-footer a {
            color: var(--primary);
            text-decoration: none;
            font-weight: 600;
            margin-left: 4px;
        }

        .auth-footer a:hover {
            text-decoration: underline;
        }

        /* Responsive */
        @media (max-width: 480px) {
            .auth-card {
                padding: 32px 24px;
            }
            .form-row {
                grid-template-columns: 1fr;
                gap: 0;
            }
        }
    </style>
</head>
<body>

<div class="auth-wrapper">
    <div class="auth-card">

        <div class="auth-header">
            <div class="logo-container">
                <!-- Exact same logo from Login & Landing -->
                <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <polygon points="12 2 2 7 12 12 22 7 12 2"></polygon>
                    <polyline points="2 17 12 22 22 17"></polyline>
                    <polyline points="2 12 12 17 22 12"></polyline>
                </svg>
            </div>
            <h1>Create Your Account</h1>
            <p>Join us and get started today.</p>
        </div>

        <!-- JSP Placeholders: Change style="display:none;" to "display:block;" using your JSP logic -->
<%--        <div class="alert error" style="display: none;">--%>
<%--            <!-- Example: <c:out value="${errorMessage}" /> -->--%>
<%--            Username or email already exists.--%>
<%--        </div>--%>

<%--        <div class="alert success" style="display: none;">--%>
<%--            <!-- Example: <c:out value="${successMessage}" /> -->--%>
<%--            Account created successfully! Please login.--%>
<%--        </div>--%>

        <%
            String errorMessage = (String) request.getAttribute("errorMessage");
            if (errorMessage != null) {
        %>

        <div class="alert error">
            <%= errorMessage %>
        </div>

        <%
            }
        %>

<%--        <%--%>
<%--            String successMessage = (String) request.getAttribute("successMessage");--%>
<%--            if (successMessage != null) {--%>
<%--        %>--%>

<%--        <div class="alert success">--%>
<%--            <%= successMessage %>--%>
<%--        </div>--%>

<%--        <%--%>
<%--            }--%>
<%--        %>--%>

<%-- ======================================================= Form code =======================================--%>
        <form action="<%= request.getContextPath() %>/SignUpServlet" method="post">

            <div class="form-row">
                <div class="form-group">
                    <label for="fullName">Full Name</label>
                    <div class="input-wrapper">
                        <!-- User Icon -->
                        <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <path d="M20 21v-2a4 4 0 0 0-4-4H8a4 4 0 0 0-4 4v2"></path>
                            <circle cx="12" cy="7" r="4"></circle>
                        </svg>
                        <input type="text" id="fullName" name="fullName" placeholder="John Doe" required autocomplete="name">
                    </div>
                </div>

                <div class="form-group">
                    <label for="username">Username</label>
                    <div class="input-wrapper">
                        <!-- At Sign Icon -->
                        <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <circle cx="12" cy="12" r="4"></circle>
                            <path d="M16 8v5a3 3 0 0 0 6 0v-1a10 10 0 1 0-3.92 7.94"></path>
                        </svg>
                        <input type="text" id="username" name="username" placeholder="johndoe123" required autocomplete="username">
                    </div>
                </div>
            </div>

            <div class="form-group">
                <label for="email">Email Address</label>
                <div class="input-wrapper">
                    <!-- Mail Icon -->
                    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <path d="M4 4h16c1.1 0 2 .9 2 2v12c0 1.1-.9 2-2 2H4c-1.1 0-2-.9-2-2V6c0-1.1.9-2 2-2z"></path>
                        <polyline points="22,6 12,13 2,6"></polyline>
                    </svg>
                    <input type="email" id="email" name="email" placeholder="john@example.com" required autocomplete="email">
                </div>
            </div>

            <div class="form-group">
                <label for="password">Password</label>
                <div class="input-wrapper">
                    <!-- Lock Icon -->
                    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <rect x="3" y="11" width="18" height="11" rx="2" ry="2"></rect>
                        <path d="M7 11V7a5 5 0 0 1 10 0v4"></path>
                    </svg>
                    <input type="password" id="password" name="password" placeholder="Create a password" required autocomplete="new-password">

                    <!-- Toggle Password Icon -->
                    <button type="button" class="toggle-password" onclick="togglePasswordVisibility('password', 'eye-icon-1')" aria-label="Toggle password visibility">
                        <svg id="eye-icon-1" xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"></path>
                            <circle cx="12" cy="12" r="3"></circle>
                        </svg>
                    </button>
                </div>

                <!-- Password Strength Meter UI -->
                <div class="password-strength-container">
                    <div class="password-strength-bars">
                        <div class="strength-bar" id="bar-1"></div>
                        <div class="strength-bar" id="bar-2"></div>
                        <div class="strength-bar" id="bar-3"></div>
                    </div>
                    <div class="password-strength-text" id="strength-text">Password strength</div>
                </div>
            </div>

            <div class="form-group">
                <label for="confirmPassword">Confirm Password</label>
                <div class="input-wrapper">
                    <!-- Lock Check Icon -->
                    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <rect x="3" y="11" width="18" height="11" rx="2" ry="2"></rect>
                        <path d="M7 11V7a5 5 0 0 1 10 0v4"></path>
                    </svg>
                    <input type="password" id="confirmPassword" name="confirmPassword" placeholder="Confirm your password" required autocomplete="new-password">

                    <!-- Toggle Password Icon -->
                    <button type="button" class="toggle-password" onclick="togglePasswordVisibility('confirmPassword', 'eye-icon-2')" aria-label="Toggle password visibility">
                        <svg id="eye-icon-2" xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                            <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"></path>
                            <circle cx="12" cy="12" r="3"></circle>
                        </svg>
                    </button>
                </div>
            </div>

            <div class="terms-row">
                <label class="checkbox-label">
                    <input type="checkbox" name="terms" required>
                    <span>I agree to the <a href="#">Terms & Conditions</a> and <a href="#">Privacy Policy</a>.</span>
                </label>
            </div>

            <button type="submit" class="btn btn-primary">Create Account</button>

        </form>

        <div class="divider">
            <span>OR</span>
        </div>

        <button type="button" class="btn btn-social">
            <!-- Google Icon SVG -->
            <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 48 48">
                <path fill="#EA4335" d="M24 9.5c3.54 0 6.71 1.22 9.21 3.6l6.85-6.85C35.9 2.38 30.47 0 24 0 14.62 0 6.51 5.38 2.56 13.22l7.98 6.19C12.43 13.72 17.74 9.5 24 9.5z"/>
                <path fill="#4285F4" d="M46.98 24.55c0-1.57-.15-3.09-.38-4.55H24v9.02h12.94c-.58 2.96-2.26 5.48-4.78 7.18l7.73 6c4.51-4.18 7.09-10.36 7.09-17.65z"/>
                <path fill="#FBBC05" d="M10.53 28.59c-.48-1.45-.76-2.99-.76-4.59s.27-3.14.76-4.59l-7.98-6.19C.92 16.46 0 20.12 0 24c0 3.88.92 7.54 2.56 10.78l7.97-6.19z"/>
                <path fill="#34A853" d="M24 48c6.48 0 11.93-2.13 15.89-5.81l-7.73-6c-2.15 1.45-4.92 2.3-8.16 2.3-6.26 0-11.57-4.22-13.47-9.91l-7.98 6.19C6.51 42.62 14.62 48 24 48z"/>
            </svg>
            Continue with Google
        </button>

        <div class="auth-footer">
            Already have an account? <a href="login.jsp">Login</a>
        </div>

    </div>
</div>

<!-- JavaScript for UI interactions -->
<script>
    // Password Visibility Toggle
    function togglePasswordVisibility(inputId, iconId) {
        const passwordInput = document.getElementById(inputId);
        const eyeIcon = document.getElementById(iconId);

        if (passwordInput.type === 'password') {
            passwordInput.type = 'text';
            eyeIcon.innerHTML = `
                    <path d="M17.94 17.94A10.07 10.07 0 0 1 12 20c-7 0-11-8-11-8a18.45 18.45 0 0 1 5.06-5.94M9.9 4.24A9.12 9.12 0 0 1 12 4c7 0 11 8 11 8a18.5 18.5 0 0 1-2.16 3.19m-6.72-1.07a3 3 0 1 1-4.24-4.24"></path>
                    <line x1="1" y1="1" x2="23" y2="23"></line>
                `;
        } else {
            passwordInput.type = 'password';
            eyeIcon.innerHTML = `
                    <path d="M1 12s4-8 11-8 11 8 11 8-4 8-11 8-11-8-11-8z"></path>
                    <circle cx="12" cy="12" r="3"></circle>
                `;
        }
    }

    // UI-Only Password Strength Indicator
    const passwordInput = document.getElementById('password');
    const bar1 = document.getElementById('bar-1');
    const bar2 = document.getElementById('bar-2');
    const bar3 = document.getElementById('bar-3');
    const strengthText = document.getElementById('strength-text');

    passwordInput.addEventListener('input', function() {
        const val = passwordInput.value;
        let strength = 0;

        if (val.length > 0) strength += 1; // Basic length
        if (val.length >= 8) strength += 1; // Good length
        if (val.match(/[A-Z]/) && val.match(/[0-9]/) && val.match(/[^A-Za-z0-9]/)) strength += 1; // Complexity

        // Reset colors
        bar1.style.backgroundColor = 'var(--border)';
        bar2.style.backgroundColor = 'var(--border)';
        bar3.style.backgroundColor = 'var(--border)';
        strengthText.style.color = 'var(--text-muted)';

        if (val.length === 0) {
            strengthText.textContent = 'Password strength';
        } else if (strength === 1) {
            bar1.style.backgroundColor = '#ef4444'; // Red
            strengthText.textContent = 'Weak';
            strengthText.style.color = '#ef4444';
        } else if (strength === 2) {
            bar1.style.backgroundColor = '#f59e0b'; // Yellow
            bar2.style.backgroundColor = '#f59e0b';
            strengthText.textContent = 'Medium';
            strengthText.style.color = '#f59e0b';
        } else if (strength >= 3) {
            bar1.style.backgroundColor = '#10b981'; // Green
            bar2.style.backgroundColor = '#10b981';
            bar3.style.backgroundColor = '#10b981';
            strengthText.textContent = 'Strong';
            strengthText.style.color = '#10b981';
        }
    });
</script>
</body>
</html>