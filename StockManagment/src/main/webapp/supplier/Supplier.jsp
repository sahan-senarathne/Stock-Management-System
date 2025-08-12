<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="UserPackage.UserModel" %>
<%
    UserModel user = (UserModel) session.getAttribute("loggedUser");
    if (user == null || !"supplier".equalsIgnoreCase(user.getRole())) {
        out.println("<h3>Access Denied: Supplier only.</h3>");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>StockSmart - Supplier Dashboard</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary-color: #10b981;
            --accent-color: #3b82f6;
            --bg-color: #f9fafb;
            --text-color: #1f2937;
            --card-bg: #ffffff;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Inter', sans-serif;
            background-color: var(--bg-color);
            color: var(--text-color);
        }

        .header {
            background-color: var(--primary-color);
            color: white;
            padding: 20px 40px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }

        .header h1 {
            font-size: 1.8rem;
        }

        .header .user-info {
            font-size: 1rem;
        }

        .container {
            max-width: 1000px;
            margin: 40px auto;
            padding: 20px;
        }

        .card {
            background: var(--card-bg);
            border-radius: 12px;
            padding: 30px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.05);
            margin-bottom: 20px;
        }

        .card h2 {
            margin-bottom: 10px;
            font-size: 1.4rem;
            color: var(--accent-color);
        }

        .card p {
            font-size: 1rem;
        }

        .actions {
            margin-top: 15px;
        }

        .coming-soon {
            display: inline-block;
            pointer-events: none;
            opacity: 0.6;
            background-color: #94a3b8;
            color: white;
            padding: 10px 20px;
            border-radius: 6px;
            text-decoration: none;
            font-weight: 500;
            margin-right: 10px;
            position: relative;
        }

        .soon-badge {
            background-color: #fbbf24;
            color: #1f2937;
            font-size: 0.75rem;
            padding: 2px 6px;
            border-radius: 4px;
            margin-left: 8px;
        }
    </style>
</head>
<body>

    <div class="header">
        <h1>Welcome, <%= user.getUsername() %></h1>
        <div class="user-info">
            Role: <strong>Supplier</strong> |
            <a href="<%= request.getContextPath() %>/LogoutServlet">Logout</a>
        </div>
    </div>

    <div class="container">
        <div class="card">
            <h2>Your Supply Dashboard</h2>
            <p>Manage the items you've supplied, check inventory levels, and update your profile information.</p>
            <div class="actions">
                <a class="coming-soon">View Supplied Stocks <span class="soon-badge">Coming Soon</span></a>
                <a class="coming-soon">Update Profile <span class="soon-badge">Coming Soon</span></a>
            </div>
        </div>

        <div class="card">
            <h2>Recent Activity</h2>
            <a class="coming-soon">Update Profile <span class="soon-badge">Coming Soon</span></a>
        </div>
    </div>

</body>
</html>
