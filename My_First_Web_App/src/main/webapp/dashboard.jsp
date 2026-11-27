<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>MyWebsite Dashboard</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        html {
            scroll-behavior: smooth;
        }

        body {
            background: #f2f4f8;
            min-height: 100vh;
        }

        /* Navbar */
        .navbar {
            background: #222;
            color: white;
            padding: 18px 7%;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .logo {
            font-size: 25px;
            font-weight: bold;
        }

        .nav-links {
            display: flex;
            list-style: none;
            gap: 30px;
        }

        .nav-links a {
            color: white;
            text-decoration: none;
            font-size: 16px;
            transition: 0.3s;
        }

        .nav-links a:hover {
            color: #00aaff;
        }

        /* Home Section */
        .home {
            text-align: center;
            padding: 100px 20px;
            background: white;
        }

        .home h1 {
            font-size: 38px;
            color: #222;
            margin-bottom: 15px;
        }

        .home p {
            color: #666;
            font-size: 18px;
            line-height: 1.7;
        }

        /* Common Sections */
        .section {
            max-width: 1100px;
            margin: 40px auto;
            padding: 40px 30px;
            background: white;
            border-radius: 12px;
            box-shadow: 0 4px 15px rgba(0,0,0,0.08);
            text-align: center;
        }

        .section h2 {
            color: #222;
            margin-bottom: 20px;
            font-size: 28px;
        }

        .section p {
            color: #666;
            line-height: 1.8;
            font-size: 16px;
        }

        /* Services */
        .service-container {
            display: flex;
            justify-content: center;
            gap: 25px;
            flex-wrap: wrap;
            margin-top: 25px;
        }

        .service-box {
            background: #f2f4f8;
            padding: 25px;
            width: 250px;
            border-radius: 10px;
        }

        .service-box h3 {
            color: #007bff;
            margin-bottom: 12px;
        }

        /* Footer */
        footer {
            background: #222;
            color: white;
            text-align: center;
            padding: 20px;
            margin-top: 50px;
        }

        /* Responsive Design */
        @media(max-width: 600px) {
            .navbar {
                padding: 18px 5%;
                flex-direction: column;
                gap: 15px;
            }

            .nav-links {
                gap: 15px;
                flex-wrap: wrap;
                justify-content: center;
            }

            .home {
                padding: 65px 15px;
            }

            .home h1 {
                font-size: 28px;
            }

            .section {
                margin: 25px 15px;
                padding: 30px 20px;
            }
        }
    </style>
</head>

<body>

    <!-- Navbar -->
    <nav class="navbar">

        <div class="logo">MyWebsite</div>

        <ul class="nav-links">
            <li><a href="#home">Home</a></li>
            <li><a href="#about">About</a></li>
            <li><a href="#services">Services</a></li>
            <li><a href="#contact">Contact</a></li>
        </ul>

    </nav>

    <!-- Home -->
    <section class="home" id="home">

        <h1>Welcome to MyWebsite</h1>
        

        <p>
            Welcome to : <%=request.getAttribute("username") %>
        </p>

    </section>

    <!-- About -->
    <section class="section" id="about">

        <h2>About Us</h2>

        <p>
            MyWebsite is a platform designed to provide
            useful information and services to users.
            Our goal is to create a simple and user-friendly
            experience for everyone.
        </p>

    </section>

    <!-- Services -->
    <section class="section" id="services">

        <h2>Our Services</h2>

        <div class="service-container">

            <div class="service-box">
                <h3>Web Development</h3>
                <p>Creating responsive and user-friendly websites.</p>
            </div>

            <div class="service-box">
                <h3>Software Development</h3>
                <p>Developing useful software applications.</p>
            </div>

            <div class="service-box">
                <h3>Web Design</h3>
                <p>Designing attractive and modern web pages.</p>
            </div>

        </div>

    </section>

    <!-- Contact -->
    <section class="section" id="contact">

        <h2>Contact Us</h2>

        <p>Email: support@mywebsite.com</p>
        <p>Phone: +91 9876543210</p>

    </section>

    <!-- Footer -->
    <footer>

        <p>&copy; 2026 MyWebsite. All Rights Reserved.</p>

    </footer>

</body>
</html>