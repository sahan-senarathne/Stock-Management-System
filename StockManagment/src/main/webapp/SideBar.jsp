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
        /* Main container - Sidebar & Content in Same Row */
        .dashboard-container {
            display: flex;
            height: 100vh;
        }
        /* Sidebar */
        .sidebar {
            width: 250px;
            background-color: white;
            border-right: 1px solid #e5e7eb;
            padding: 30px 20px;
            flex-shrink: 0; /* Prevent shrinking */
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
            cursor: pointer;
        }
        .nav-menu a:hover, .nav-menu a.active {
            background-color: #f3f4f6;
            color: var(--primary-color);
        }
        /* Main Content */
        .main-content {
            flex-grow: 1;
            padding: 30px;
            overflow-y: auto; /* Enable scrolling if content overflows */
            background-color: var(--background-color);
        }
    </style>
</head>
<body>
    <div class="dashboard-container">
        <!-- Sidebar -->
        <div class="sidebar">
            <div class="logo">StockSmart</div>
            <ul class="nav-menu">
                <li><a href="#" id="dashboard-link" onclick="loadPage('Home.jsp', 'dashboard-link')">Dashboard</a></li>
                <li><a href="#" id="stock-link" onclick="loadPage('/StockManagment/GetAllServlet', 'stock-link')">Stocks</a></li>
                <%-- Show this only if role is admin --%>
			    <%
				    String role = (String) session.getAttribute("userRole");
				    if (role != null && "admin".equalsIgnoreCase(role)) {
				%>
			        <li><a href="#" id="user-link" onclick="loadPage('GetAllUsersServlet', 'user-link')">User Management</a></li>
			    <%
			        }
			    %>

                <li><a href="LogoutServlet">Logout</a></li>
            </ul>
        </div>
        
    </div>
    
    <script>
    function loadPage(url, activeLinkId) {
        // Load the new page
        window.location.href = url;

        // Remove 'active' class from all links
        document.querySelectorAll('.nav-menu a').forEach(link => {
            link.classList.remove('active');
        });

        // Add 'active' class to the clicked link
        document.getElementById(activeLinkId).classList.add('active');
    }
</script>
</body>
</html>
