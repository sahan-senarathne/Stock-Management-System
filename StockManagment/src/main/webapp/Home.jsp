<%@ page import="UserPackage.UserModel" %>
<%@ page import="javax.servlet.http.HttpSession" %>
<%
    HttpSession sessionObj = request.getSession(false);
    UserModel user = (sessionObj != null) ? (UserModel) sessionObj.getAttribute("loggedUser") : null;
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>StockSmart - Dashboard</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary-color: #3b82f6;
            --secondary-color: #10b981;
            --background-color: #f4f5f7;
            --text-color: #1f2937;
            --card-bg: white;
        }
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }
        body {
            font-family: 'Inter', sans-serif;
            background-color: var(--background-color);
            color: var(--text-color);
        }
        .dashboard-container {
            display: grid;
            grid-template-columns: 250px 1fr;
            min-height: 100vh;
        }
        .sidebar {
            background-color: white;
            border-right: 1px solid #e5e7eb;
            padding: 30px 20px;
        }
        .logo {
            font-size: 1.5rem;
            font-weight: 700;
            color: var(--primary-color);
            text-align: center;
            margin-bottom: 40px;
        }
        .nav-menu {
            list-style: none;
        }
        .nav-menu li {
            margin-bottom: 10px;
        }
        .nav-menu a {
            display: flex;
            align-items: center;
            padding: 12px 15px;
            text-decoration: none;
            color: var(--text-color);
            border-radius: 8px;
            transition: background-color 0.3s ease;
        }
        .nav-menu a:hover, .nav-menu a.active {
            background-color: #f3f4f6;
            color: var(--primary-color);
        }
        .main-content {
            padding: 30px;
        }
        .dashboard-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
        }
        .welcome-text h1 {
            font-size: 1.8rem;
        }
        .quick-stats {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 20px;
        }
        .stat-card {
            background-color: var(--card-bg);
            border-radius: 12px;
            padding: 20px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.05);
            text-align: center;
        }
        .stat-card .stat-value {
            font-size: 1.8rem;
            font-weight: 600;
            color: var(--primary-color);
            margin-top: 10px;
        }
        .stat-card .stat-label {
            color: #6b7280;
            font-size: 0.9rem;
        }

        .wrapper {
            display: flex;
        }

    </style>
</head>
<body>
    <div class="wrapper">
        <jsp:include page="SideBar.jsp" />
        <div class="dashboard-container">
            <div class="main-content">
                <div class="dashboard-header">
                    <div class="welcome-text">
                        <h2>Welcome, <% if (user != null) { out.print(user.getUsername()); } else { out.print("Guest"); } %>!</h2>
                        <p>Here's an overview of your stock portfolio</p>
                    </div>
                </div>
                
            </div>
        </div>
    </div>
</body>
</html>