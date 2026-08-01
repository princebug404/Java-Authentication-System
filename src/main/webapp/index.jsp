<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Zilch Auth - Home</title>
    <!-- Modern font -->
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@400;500;600;700&display=swap" rel="stylesheet">

    <style>
        /* ==========================================================================
           EXACT SAME CSS VARIABLES FROM LOGIN PAGE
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
            background-attachment: fixed;
            color: var(--text-main);
            min-height: 100vh;
            display: flex;
            flex-direction: column;
            overflow-x: hidden;
        }

        .container {
            width: 100%;
            max-width: 1200px;
            margin: 0 auto;
            padding: 0 24px;
        }

        /* ==========================================================================
           EXACT SAME COMPONENT STYLES FROM LOGIN PAGE
           ========================================================================== */

        /* Card Style (mirrors .login-card) */
        .card {
            background: var(--card-bg);
            border-radius: 16px;
            padding: 40px;
            box-shadow: 0 10px 25px -5px rgba(0, 0, 0, 0.05), 0 8px 10px -6px rgba(0, 0, 0, 0.01);
        }

        /* Logo Container Style */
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

        /* Button Styles */
        .btn {
            padding: 12px 20px;
            border-radius: 8px;
            font-size: 15px;
            font-weight: 600;
            cursor: pointer;
            transition: all 0.2s ease;
            font-family: inherit;
            display: inline-flex;
            align-items: center;
            justify-content: center;
            gap: 8px;
            text-decoration: none;
            border: 1px solid transparent;
        }

        .btn-primary {
            background-color: var(--primary);
            color: white;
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

        .btn-secondary {
            background-color: var(--card-bg);
            color: var(--text-main);
            border-color: var(--border);
        }

        .btn-secondary:hover {
            background-color: var(--bg-gradient-1);
        }

        /* To keep buttons inside forms without breaking layout */
        .form-inline {
            display: inline-block;
            margin: 0;
            padding: 0;
        }

        /* ==========================================================================
           LANDING PAGE SPECIFIC LAYOUT
           ========================================================================== */

        /* Navigation */
        .navbar {
            position: sticky;
            top: 0;
            z-index: 100;
            background: rgba(255, 255, 255, 0.85);
            backdrop-filter: blur(12px);
            border-bottom: 1px solid var(--border);
            padding: 16px 0;
        }

        .nav-content {
            display: flex;
            align-items: center;
            justify-content: space-between;
        }

        .nav-brand {
            display: flex;
            align-items: center;
            gap: 12px;
            font-weight: 700;
            font-size: 20px;
            color: var(--text-main);
            text-decoration: none;
        }

        .nav-brand svg {
            width: 28px;
            height: 28px;
            color: var(--primary);
        }

        .nav-links {
            display: flex;
            gap: 32px;
            align-items: center;
        }

        .nav-links a {
            color: var(--text-muted);
            text-decoration: none;
            font-size: 15px;
            font-weight: 500;
            transition: color 0.2s;
        }

        .nav-links a:hover {
            color: var(--primary);
        }

        .nav-actions {
            display: flex;
            gap: 12px;
            align-items: center;
        }

        /* Hero Section */
        .hero {
            padding: 100px 0 80px;
            display: grid;
            grid-template-columns: 1fr 1fr;
            gap: 60px;
            align-items: center;
        }

        .hero-content h1 {
            font-size: 48px;
            font-weight: 700;
            line-height: 1.15;
            margin-bottom: 24px;
            color: var(--text-main);
            letter-spacing: -0.02em;
        }

        .hero-content p {
            font-size: 18px;
            color: var(--text-muted);
            line-height: 1.6;
            margin-bottom: 32px;
            max-width: 480px;
        }

        .hero-actions {
            display: flex;
            gap: 16px;
        }

        .hero-illustration {
            width: 100%;
            height: auto;
            animation: float 6s ease-in-out infinite;
        }

        @keyframes float {
            0% { transform: translateY(0px); }
            50% { transform: translateY(-15px); }
            100% { transform: translateY(0px); }
        }

        /* Features Section */
        .features {
            padding: 80px 0;
        }

        .section-header {
            text-align: center;
            margin-bottom: 56px;
        }

        .section-header h2 {
            font-size: 32px;
            font-weight: 700;
            margin-bottom: 16px;
        }

        .section-header p {
            color: var(--text-muted);
            font-size: 16px;
        }

        .features-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 32px;
        }

        .feature-card h3 {
            font-size: 20px;
            font-weight: 600;
            margin-bottom: 12px;
        }

        .feature-card p {
            color: var(--text-muted);
            font-size: 15px;
            line-height: 1.6;
        }

        /* About Project Section */
        .about-project {
            padding: 60px 0;
        }

        .about-card {
            display: flex;
            flex-direction: column;
            align-items: center;
            text-align: center;
            background: linear-gradient(to right, #ffffff, var(--primary-light));
            border: 1px solid var(--border);
        }

        .tech-stack {
            display: flex;
            flex-wrap: wrap;
            gap: 12px;
            justify-content: center;
            margin-top: 24px;
        }

        .tech-badge {
            background: white;
            color: var(--primary);
            border: 1px solid var(--border);
            padding: 6px 16px;
            border-radius: 20px;
            font-size: 13px;
            font-weight: 600;
            box-shadow: 0 2px 4px rgba(0,0,0,0.02);
        }

        /* CTA Section */
        .cta-section {
            padding: 80px 0 120px;
            text-align: center;
        }

        .cta-section .card {
            max-width: 800px;
            margin: 0 auto;
            background-color: var(--primary);
            color: white;
            background-image: linear-gradient(135deg, var(--primary) 0%, var(--primary-hover) 100%);
        }

        .cta-section h2 {
            font-size: 32px;
            margin-bottom: 16px;
            color: white;
        }

        .cta-section p {
            color: var(--primary-light);
            font-size: 18px;
            margin-bottom: 32px;
        }

        .cta-section .btn-secondary {
            color: var(--primary);
            border: none;
        }

        .cta-section .btn-secondary:hover {
            background-color: var(--bg-gradient-1);
            transform: translateY(-1px);
        }

        /* Footer */
        .footer {
            margin-top: auto;
            background: var(--card-bg);
            border-top: 1px solid var(--border);
            padding: 48px 0 24px;
        }

        .footer-grid {
            display: grid;
            grid-template-columns: 2fr 1fr 1fr;
            gap: 48px;
            margin-bottom: 48px;
        }

        .footer-brand p {
            color: var(--text-muted);
            margin-top: 16px;
            font-size: 14px;
            line-height: 1.6;
            max-width: 300px;
        }

        .footer-links h4 {
            font-size: 16px;
            font-weight: 600;
            margin-bottom: 20px;
        }

        .footer-links ul {
            list-style: none;
        }

        .footer-links li {
            margin-bottom: 12px;
        }

        .footer-links a {
            color: var(--text-muted);
            text-decoration: none;
            font-size: 14px;
            transition: color 0.2s;
        }

        .footer-links a:hover {
            color: var(--primary);
        }

        .footer-bottom {
            border-top: 1px solid var(--border);
            padding-top: 24px;
            display: flex;
            justify-content: space-between;
            align-items: center;
            color: var(--text-muted);
            font-size: 14px;
        }

        .social-icons {
            display: flex;
            gap: 16px;
        }

        .social-icons a {
            color: var(--text-muted);
            transition: color 0.2s;
        }

        .social-icons a:hover {
            color: var(--primary);
        }

        /* Mobile Menu Toggle */
        .mobile-menu-btn {
            display: none;
            background: none;
            border: none;
            color: var(--text-main);
            cursor: pointer;
        }

        /* Responsive */
        @media (max-width: 992px) {
            .hero {
                grid-template-columns: 1fr;
                text-align: center;
                padding: 60px 0;
            }
            .hero-content p {
                margin: 0 auto 32px;
            }
            .hero-actions {
                justify-content: center;
            }
            .features-grid {
                grid-template-columns: 1fr;
                max-width: 500px;
                margin: 0 auto;
            }
            .hero-illustration {
                max-width: 500px;
                margin: 0 auto;
            }
        }

        @media (max-width: 768px) {
            .nav-links, .nav-actions {
                display: none; /* In a full project, add JS to toggle menu */
            }
            .mobile-menu-btn {
                display: block;
            }
            .hero-content h1 {
                font-size: 36px;
            }
            .footer-grid {
                grid-template-columns: 1fr;
                gap: 32px;
            }
        }
    </style>
</head>
<body>

<!-- Sticky Navigation -->
<nav class="navbar">
    <div class="container nav-content">
        <a href="#" class="nav-brand">
            <!-- Exact Same Logo from Login -->
            <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                <polygon points="12 2 2 7 12 12 22 7 12 2"></polygon>
                <polyline points="2 17 12 22 22 17"></polyline>
                <polyline points="2 12 12 17 22 12"></polyline>
            </svg>
            Zilch Auth
        </a>

        <div class="nav-links">
            <a href="#home">Home</a>
            <a href="#features">Features</a>
            <a href="#about">About</a>
            <a href="#contact">Contact</a>
        </div>

        <div class="nav-actions">
            <!-- Using forms to route exactly as requested -->
            <form action="views/login.jsp" method="get" class="form-inline">
                <button type="submit" class="btn btn-secondary">Login</button>
            </form>
            <form action="views/signup.jsp" method="get" class="form-inline">
                <button type="submit" class="btn btn-primary">Sign Up</button>
            </form>
        </div>

        <button class="mobile-menu-btn">
            <svg xmlns="http://www.w3.org/2000/svg" width="24" height="24" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><line x1="3" y1="12" x2="21" y2="12"></line><line x1="3" y1="6" x2="21" y2="6"></line><line x1="3" y1="18" x2="21" y2="18"></line></svg>
        </button>
    </div>
</nav>

<!-- Hero Section -->
<header id="home" class="hero container">
    <div class="hero-content">
        <h1>Secure Authentication Made Simple</h1>
        <p>A robust, modern authentication system built with Java Servlets. Secure your users' data seamlessly with enterprise-grade architecture.</p>
        <div class="hero-actions">
            <form action="views/signup.jsp" method="get" class="form-inline">
                <button type="submit" class="btn btn-primary">Get Started</button>
            </form>
            <form action="views/login.jsp" method="get" class="form-inline">
                <button type="submit" class="btn btn-secondary">Sign In</button>
            </form>
        </div>
    </div>
    <div class="hero-image">
        <!-- Modern Security Illustration mapping the design style -->
        <svg class="hero-illustration" viewBox="0 0 400 300" xmlns="http://www.w3.org/2000/svg">
            <rect x="50" y="80" width="300" height="200" rx="16" fill="#ffffff" stroke="#cbd5e1" stroke-width="2" style="filter: drop-shadow(0 10px 25px rgba(0,0,0,0.05));"/>
            <circle cx="200" cy="180" r="50" fill="#e0f2fe" stroke="#0284c7" stroke-width="2"/>
            <!-- Lock Icon inside center -->
            <rect x="185" y="175" width="30" height="20" rx="4" fill="#0284c7"/>
            <path d="M190 175 V 165 A 10 10 0 0 1 210 165 V 175" fill="none" stroke="#0284c7" stroke-width="4" stroke-linecap="round"/>
            <!-- Abstract UI elements -->
            <line x1="80" y1="120" x2="160" y2="120" stroke="#cbd5e1" stroke-width="6" stroke-linecap="round"/>
            <line x1="80" y1="140" x2="130" y2="140" stroke="#cbd5e1" stroke-width="6" stroke-linecap="round"/>

            <line x1="240" y1="120" x2="320" y2="120" stroke="#cbd5e1" stroke-width="6" stroke-linecap="round"/>
            <line x1="270" y1="140" x2="320" y2="140" stroke="#cbd5e1" stroke-width="6" stroke-linecap="round"/>

            <!-- Floating decorative elements -->
            <circle cx="90" cy="50" r="15" fill="#f8fafc" stroke="#cbd5e1" stroke-width="2"/>
            <circle cx="330" cy="40" r="25" fill="#f8fafc" stroke="#cbd5e1" stroke-width="2"/>
            <polygon points="310,250 330,220 350,250" fill="#e0f2fe" stroke="#0284c7" stroke-width="2"/>
        </svg>
    </div>
</header>

<!-- Features Section -->
<section id="features" class="features container">
    <div class="section-header">
        <h2>Everything you need</h2>
        <p>Enterprise-grade security without the complex setup.</p>
    </div>

    <div class="features-grid">
        <!-- Feature 1 -->
        <div class="card feature-card">
            <div class="logo-container">
                <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M21 2l-2 2m-7.61 7.61a5.5 5.5 0 1 1-7.778 7.778 5.5 5.5 0 0 1 7.777-7.777zm0 0L15.5 7.5m0 0l3 3L22 7l-3-3m-3.5 3.5L19 4"></path>
                </svg>
            </div>
            <h3>Secure Login</h3>
            <p>Robust password hashing and validation protocols designed to keep user credentials safe from modern threats.</p>
        </div>

        <!-- Feature 2 -->
        <div class="card feature-card">
            <div class="logo-container">
                <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M13 2L3 14h9l-1 8 10-12h-9l1-8z"></path>
                </svg>
            </div>
            <h3>Fast Performance</h3>
            <p>Optimized JSP and Servlet architecture ensuring lightning-fast rendering and minimal server latency.</p>
        </div>

        <!-- Feature 3 -->
        <div class="card feature-card">
            <div class="logo-container">
                <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                    <path d="M17 21v-2a4 4 0 0 0-4-4H5a4 4 0 0 0-4 4v2"></path>
                    <circle cx="9" cy="7" r="4"></circle>
                    <path d="M23 21v-2a4 4 0 0 0-3-3.87"></path>
                    <path d="M16 3.13a4 4 0 0 1 0 7.75"></path>
                </svg>
            </div>
            <h3>Easy User Management</h3>
            <p>Clean database integration makes adding, modifying, and handling user sessions incredibly straightforward.</p>
        </div>
    </div>
</section>

<!-- About Project -->
<section id="about" class="about-project container">
    <div class="card about-card">
        <h2>Under the Hood</h2>
        <p style="color: var(--text-muted); margin-top: 12px; max-width: 600px; line-height: 1.6;">
            This project represents a classical yet highly polished approach to web development. We've bridged the gap between robust backend Java infrastructure and a premium, modern frontend experience.
        </p>
        <div class="tech-stack">
            <span class="tech-badge">Java Servlets</span>
            <span class="tech-badge">JSP</span>
            <span class="tech-badge">JDBC</span>
            <span class="tech-badge">MySQL</span>
            <span class="tech-badge">Maven</span>
            <span class="tech-badge">HTML/CSS</span>
        </div>
    </div>
</section>

<!-- Call to Action -->
<section class="cta-section container">
    <div class="card">
        <h2>Ready to secure your application?</h2>
        <p>Join thousands of developers using our Java-based authentication boilerplate.</p>
        <form action="views/signup.jsp" method="get" class="form-inline">
            <button type="submit" class="btn btn-secondary">
                Create an Account
                <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round" style="margin-left: 4px;"><line x1="5" y1="12" x2="19" y2="12"></line><polyline points="12 5 19 12 12 19"></polyline></svg>
            </button>
        </form>
    </div>
</section>

<!-- Footer -->
<footer class="footer">
    <div class="container">
        <div class="footer-grid">
            <div class="footer-brand">
                <a href="#" class="nav-brand">
                    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round">
                        <polygon points="12 2 2 7 12 12 22 7 12 2"></polygon>
                        <polyline points="2 17 12 22 22 17"></polyline>
                        <polyline points="2 12 12 17 22 12"></polyline>
                    </svg>
                    Zilch Auth
                </a>
                <p>Building secure, elegant, and modern authentication interfaces for Java Enterprise applications.</p>
            </div>

            <div class="footer-links">
                <h4>Quick Links</h4>
                <ul>
                    <li><a href="#home">Home</a></li>
                    <li><a href="#features">Features</a></li>
                    <li><a href="#about">About</a></li>
                    <li><a href="views/login.jsp">Login</a></li>
                </ul>
            </div>

            <div class="footer-links">
                <h4>Legal</h4>
                <ul>
                    <li><a href="#">Privacy Policy</a></li>
                    <li><a href="#">Terms of Service</a></li>
                    <li><a href="#">Security</a></li>
                </ul>
            </div>
        </div>

        <div class="footer-bottom">
            <div>&copy; 2023 Zilch Auth Project. All rights reserved.</div>
            <div class="social-icons">
                <!-- Generic Social SVGs -->
                <a href="#" aria-label="Twitter">
                    <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M23 3a10.9 10.9 0 0 1-3.14 1.53 4.48 4.48 0 0 0-7.86 3v1A10.66 10.66 0 0 1 3 4s-4 9 5 13a11.64 11.64 0 0 1-7 2c9 5 20 0 20-11.5a4.5 4.5 0 0 0-.08-.83A7.72 7.72 0 0 0 23 3z"></path></svg>
                </a>
                <a href="#" aria-label="GitHub">
                    <svg xmlns="http://www.w3.org/2000/svg" width="20" height="20" viewBox="0 0 24 24" fill="none" stroke="currentColor" stroke-width="2" stroke-linecap="round" stroke-linejoin="round"><path d="M9 19c-5 1.5-5-2.5-7-3m14 6v-3.87a3.37 3.37 0 0 0-.94-2.61c3.14-.35 6.44-1.54 6.44-7A5.44 5.44 0 0 0 20 4.77 5.07 5.07 0 0 0 19.91 1S18.73.65 16 2.48a13.38 13.38 0 0 0-7 0C6.27.65 5.09 1 5.09 1A5.07 5.07 0 0 0 5 4.77a5.44 5.44 0 0 0-1.5 3.78c0 5.42 3.3 6.61 6.44 7A3.37 3.37 0 0 0 9 18.13V22"></path></svg>
                </a>
            </div>
        </div>
    </div>
</footer>

<!-- Minimal JS for Mobile Menu -->
<script>
    document.querySelector('.mobile-menu-btn').addEventListener('click', function() {
        alert('Mobile menu toggle functionality would go here.');
    });
</script>
</body>
</html>