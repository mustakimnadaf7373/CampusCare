<%@ page contentType="text/html;charset=UTF-8" language="java" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title>CampusCare | College Complaint Management</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        body {
            background: #f5f7fc;
            color: #1e293b;
        }

        nav {
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 20px 8%;
            background: white;
            box-shadow: 0 2px 10px rgba(0,0,0,0.05);
        }

        .logo {
            font-size: 26px;
            font-weight: bold;
            color: #2563eb;
        }

        .nav-links a {
            text-decoration: none;
            margin-left: 25px;
            color: #334155;
            font-weight: 600;
        }

        .nav-links a:hover {
            color: #2563eb;
        }

        .hero {
            min-height: 470px;
            display: flex;
            align-items: center;
            padding: 70px 10%;
            background: linear-gradient(120deg, #eff6ff, #dbeafe);
        }

        .hero-content {
            max-width: 650px;
        }

        .hero h1 {
            font-size: 48px;
            line-height: 1.2;
            margin-bottom: 20px;
            color: #0f172a;
        }

        .hero h1 span {
            color: #2563eb;
        }

        .hero p {
            font-size: 18px;
            line-height: 1.7;
            color: #475569;
            margin-bottom: 30px;
        }

        .btn {
            display: inline-block;
            padding: 14px 25px;
            border-radius: 8px;
            text-decoration: none;
            font-weight: bold;
            margin-right: 10px;
        }

        .primary {
            background: #2563eb;
            color: white;
        }

        .secondary {
            background: white;
            color: #2563eb;
            border: 1px solid #2563eb;
        }

        .features {
            padding: 65px 8%;
            text-align: center;
        }

        .features h2 {
            font-size: 32px;
            margin-bottom: 12px;
        }

        .subtitle {
            color: #64748b;
            margin-bottom: 40px;
        }

        .cards {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 25px;
        }

        .card {
            background: white;
            padding: 35px 25px;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.05);
        }

        .card h3 {
            margin: 15px 0;
            color: #2563eb;
        }

        .card p {
            color: #64748b;
            line-height: 1.6;
        }

        .icon {
            font-size: 38px;
        }

        footer {
            background: #0f172a;
            color: white;
            text-align: center;
            padding: 25px;
            margin-top: 30px;
        }

        @media(max-width: 768px) {
            .cards {
                grid-template-columns: 1fr;
            }

            .hero h1 {
                font-size: 35px;
            }

            nav {
                flex-direction: column;
                gap: 20px;
            }

            .nav-links a {
                margin: 8px;
            }
        }
    </style>
</head>

<body>

<nav>
    <div class="logo">CampusCare.</div>

    <div class="nav-links">
        <a href="${pageContext.request.contextPath}/">Home</a>
        <a href="#features">Features</a>
        <a href="#contact">Contact</a>
        <a href="${pageContext.request.contextPath}/login">Login</a>
    </div>
</nav>

<section class="hero">

    <div class="hero-content">

        <h1>
            Your Campus,<br>
            Your Voice, <span>Our Responsibility.</span>
        </h1>

        <p>
            CampusCare is a smart college complaint management
            system that helps students report issues, track complaints
            and communicate with college administration.
        </p>

        <a href="${pageContext.request.contextPath}/register"
           class="btn primary">Get Started</a>

        <a href="#features" class="btn secondary">Explore More</a>

    </div>

</section>

<section class="features" id="features">

    <h2>How CampusCare Works</h2>

    <p class="subtitle">
        Making campus problem resolution simple and transparent.
    </p>

    <div class="cards">

        <div class="card">
            <div class="icon">📝</div>
            <h3>Submit Complaint</h3>
            <p>
                Students can easily submit complaints
                regarding campus facilities and services.
            </p>
        </div>

        <div class="card">
            <div class="icon">🔍</div>
            <h3>Track Complaints</h3>
            <p>
                Check complaint status and monitor
                progress until the issue is resolved.
            </p>
        </div>

        <div class="card">
            <div class="icon">⚡</div>
            <h3>Quick Resolution</h3>
            <p>
                Administrators can manage complaints
                and take appropriate action.
            </p>
        </div>

    </div>

</section>

<section class="features" id="login">

    <h2>Get Started with CampusCare</h2>

    <p class="subtitle">
        Choose your role to continue.
    </p>

    <a href="${pageContext.request.contextPath}/login"
       class="btn primary">Student Login</a>

    <a href="${pageContext.request.contextPath}/login"
       class="btn secondary">Admin Login</a>

</section>

<footer id="contact">
    <p>© 2026 CampusCare. All Rights Reserved.</p>
    <p>Your Campus, Your Voice.</p>
</footer>

</body>
</html>