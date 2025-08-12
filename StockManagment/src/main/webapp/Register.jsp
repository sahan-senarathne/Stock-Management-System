<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>StockSmart - Register</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary-color: #3b82f6;
            --secondary-color: #10b981
            --background-color: #f4f5f7;
            --text-color: #1f2937;
        }
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        body {
            font-family: 'Inter', sans-serif;
            background-color: var(--background-color);
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
            color: var(--text-color);
        }
        .register-container {
            background-color: white;
            border-radius: 16px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.1);
            width: 100%;
            max-width: 500px;
            padding: 40px;
            text-align: center;
        }
        .register-logo {
            font-size: 2.5rem;
            font-weight: 700;
            color: var(--primary-color);
            margin-bottom: 20px;
        }
        .register-title {
            font-size: 1.5rem;
            margin-bottom: 30px;
            color: var(--text-color);
        }
        .input-group {
            margin-bottom: 20px;
            text-align: left;
        }
        .input-group label {
            display: block;
            margin-bottom: 8px;
            font-weight: 500;
            color: var(--text-color);
        }
        .input-group input {
            width: 100%;
            padding: 12px 16px;
            border: 2px solid #e5e7eb;
            border-radius: 8px;
            font-size: 1rem;
            transition: border-color 0.3s ease;
        }
        .input-group input:focus {
            outline: none;
            border-color: var(--primary-color);
        }
        .register-btn {
            width: 100%;
            padding: 14px;
            background-color: var(--primary-color);
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }
        .register-btn:hover {
            background-color: #059669;
        }
        .login-link {
            margin-top: 20px;
            font-size: 0.9rem;
        }
        .login-link a {
            color: var(--primary-color);
            text-decoration: none;
            font-weight: 600;
        }
    </style>
</head>
<body>
    <div class="register-container">
        <div class="register-logo">StockSmart</div>
        <h2 class="register-title">Create Your Account</h2>
        <form action="UserInsertServlet" method="post">
		    <div class="input-group">
		        <label for="username">Full Name</label>
		        <input type="text" name="username" required placeholder="Enter your full name">
		    </div>
		    <div class="input-group">
		        <label for="gmail">Email</label>
		        <input type="email" name="gmail" required placeholder="Enter your email">
		    </div>
		    <div class="input-group">
		        <label for="phone">Phone</label>
		        <input type="text" name="phone" required placeholder="Enter your phone number">
		    </div>
		    <div class="input-group">
		        <label for="password">Password</label>
		        <input type="password" name="password" required placeholder="Create a strong password">
		    </div>
		    <div class="input-group">
		        <label for="nic">NIC</label>
		        <input type="text" name="nic" required placeholder="Enter your NIC number">
		    </div>
		    <button type="submit" class="register-btn">Sign Up</button>
		</form>
        <div class="login-link">
            Already have an account? <a href="Login.jsp">Login</a>
        </div>
    </div>
</body>
</html>