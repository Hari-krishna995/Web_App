<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Registration Page</title>

    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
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

        /* Form Container */
        .container {
            width: 400px;
            max-width: 90%;
            background: white;
            margin: 40px auto;
            padding: 30px 35px;
            border-radius: 12px;
            box-shadow: 0 5px 20px rgba(0,0,0,0.1);
        }

        h2 {
            text-align: center;
            margin-bottom: 25px;
            color: #222;
        }

        label {
            display: block;
            margin-bottom: 8px;
            font-weight: bold;
            color: #333;
        }

        input {
            width: 100%;
            padding: 12px;
            margin-bottom: 17px;
            border: 1px solid #ccc;
            border-radius: 6px;
            font-size: 15px;
        }

        input:focus {
            outline: none;
            border-color: #007bff;
        }

        button {
            width: 100%;
            padding: 13px;
            background: #007bff;
            color: white;
            border: none;
            border-radius: 6px;
            font-size: 16px;
            cursor: pointer;
            transition: 0.3s;
        }

        button:hover {
            background: #0056b3;
        }

        .login-link {
            text-align: center;
            margin-top: 22px;
            font-size: 14px;
        }

        .login-link a {
            color: #007bff;
            text-decoration: none;
            font-weight: bold;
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

            .container {
                margin: 30px auto;
                padding: 25px;
            }
        }
    </style>
</head>

<body>

    <nav class="navbar">

        <div class="logo">MyWebsite</div>

        <ul class="nav-links">
            <li><a href="Dashboard.html">Home</a></li>
            <li><a href="Dashboard.html#about">About</a></li>
            <li><a href="Dashboard.html#services">Services</a></li>
            <li><a href="Dashboard.html#contact">Contact</a></li>
        </ul>

    </nav>

    <div class="container">

        <h2>Register</h2>

        <form name="registration" method="post"
              action="StudentController">

            <label>First Name</label>
            <input type="text" name="firstName"
                   placeholder="Enter First Name" required>

            <label>Last Name</label>
            <input type="text" name="lastName"
                   placeholder="Enter Last Name" required>

            <label>Username</label>
            <input type="text" name="username"
                   placeholder="Enter Username" required>

            <label>Password</label>
            <input type="password" name="password"
                   placeholder="Enter Password" required>

            <label>Confirm Password</label>
            <input type="password" name="confirmpassword"
                   placeholder="Enter Confirm Password" required>

            <button type="submit">Register</button>

        </form>

        <p class="login-link">
            Already have an account?
            <a href="Login.jsp">Login</a>
        </p>

    </div>

</body>
</html>