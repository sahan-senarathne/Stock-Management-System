<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="javax.servlet.http.HttpSession" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<%
String role = (String) session.getAttribute("userRole");
if (role == null || !"admin".equals(role)) {
    response.sendRedirect("Login.jsp");
    return;
}
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register Staff - Admin Dashboard</title>
    <!-- Font Awesome for icons -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <!-- Google Fonts -->
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700&display=swap" rel="stylesheet">
    <style>
        :root {
            --primary: #4361ee;
            --primary-light: #738bff;
            --primary-dark: #2e47cc;
            --secondary: #3f3d56;
            --success: #2ec4b6;
            --danger: #e71d36;
            --warning: #ff9f1c;
            --light: #f8f9fa;
            --dark: #212529;
            --gray: #6c757d;
            --bg-light: #f5f7ff;
            --shadow: 0 5px 15px rgba(0, 0, 0, 0.1);
            --transition: all 0.3s ease;
            --border-radius: 8px;
        }

        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            font-family: 'Poppins', sans-serif;
            background-color: var(--bg-light);
            color: var(--dark);
            min-height: 100vh;
            display: flex;
        }

        /* Sidebar Styles */
        .sidebar {
            width: 250px;
            background-color: var(--secondary);
            color: white;
            height: 100vh;
            position: fixed;
            top: 0;
            left: 0;
            transition: var(--transition);
            z-index: 1000;
        }

        .sidebar-header {
            padding: 20px;
            text-align: center;
            border-bottom: 1px solid rgba(255, 255, 255, 0.1);
        }

        .sidebar-logo {
            font-size: 1.5rem;
            font-weight: 700;
            letter-spacing: 1px;
            color: white;
            display: flex;
            align-items: center;
            justify-content: center;
            margin-bottom: 10px;
        }

        .sidebar-logo i {
            margin-right: 10px;
            color: var(--primary);
        }

        .sidebar-menu {
            padding: 20px 0;
        }

        .sidebar-menu-item {
            padding: 12px 20px;
            display: flex;
            align-items: center;
            transition: var(--transition);
            color: rgba(255, 255, 255, 0.8);
            text-decoration: none;
        }

        .sidebar-menu-item:hover,
        .sidebar-menu-item.active {
            background-color: rgba(255, 255, 255, 0.1);
            color: white;
        }

        .sidebar-menu-item i {
            margin-right: 10px;
            width: 20px;
            text-align: center;
        }

        /* Main Content Area */
        .main-content {
            flex: 1;
            margin-left: 250px;
            padding: 30px;
            transition: var(--transition);
        }

        .page-header {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 30px;
        }

        .page-title {
            font-size: 1.5rem;
            font-weight: 600;
            color: var(--secondary);
        }

        .breadcrumb {
            display: flex;
            align-items: center;
            font-size: 0.875rem;
            color: var(--gray);
        }

        .breadcrumb a {
            color: var(--primary);
            text-decoration: none;
        }

        .breadcrumb i {
            margin: 0 8px;
            font-size: 10px;
        }

        /* Card Styles */
        .card {
            background-color: white;
            border-radius: var(--border-radius);
            box-shadow: var(--shadow);
            padding: 30px;
            margin-bottom: 30px;
        }

        .card-header {
            margin-bottom: 20px;
            padding-bottom: 15px;
            border-bottom: 1px solid rgba(0, 0, 0, 0.05);
        }

        .card-title {
            font-size: 1.25rem;
            font-weight: 600;
            color: var(--secondary);
            margin-bottom: 5px;
        }

        .card-subtitle {
            font-size: 0.875rem;
            color: var(--gray);
        }

        /* Form Styles */
        .form-group {
            margin-bottom: 20px;
        }

        .form-label {
            display: block;
            margin-bottom: 8px;
            font-weight: 500;
            font-size: 0.875rem;
            color: var(--secondary);
        }

        .form-control {
            width: 100%;
            padding: 12px 15px;
            border: 1px solid rgba(0, 0, 0, 0.1);
            border-radius: var(--border-radius);
            font-family: inherit;
            font-size: 0.875rem;
            transition: var(--transition);
        }

        .form-control:focus {
            outline: none;
            border-color: var(--primary-light);
            box-shadow: 0 0 0 4px rgba(67, 97, 238, 0.1);
        }

        .form-select {
            width: 100%;
            padding: 12px 15px;
            border: 1px solid rgba(0, 0, 0, 0.1);
            border-radius: var(--border-radius);
            font-family: inherit;
            font-size: 0.875rem;
            transition: var(--transition);
            background-image: url("data:image/svg+xml,%3Csvg xmlns='http://www.w3.org/2000/svg' width='16' height='16' fill='%233f3d56' viewBox='0 0 16 16'%3E%3Cpath d='M8 10.293l4.146-4.147a.5.5 0 0 1 .708.708l-4.5 4.5a.5.5 0 0 1-.708 0l-4.5-4.5a.5.5 0 1 1 .708-.708L8 10.293z'/%3E%3C/svg%3E");
            background-repeat: no-repeat;
            background-position: right 15px center;
            background-size: 16px 16px;
            -webkit-appearance: none;
            -moz-appearance: none;
            appearance: none;
        }

        .form-select:focus {
            outline: none;
            border-color: var(--primary-light);
            box-shadow: 0 0 0 4px rgba(67, 97, 238, 0.1);
        }

        .form-row {
            display: flex;
            flex-wrap: wrap;
            gap: 20px;
        }

        .form-col {
            flex: 1;
            min-width: 200px;
        }

        .btn {
            display: inline-block;
            padding: 12px 20px;
            font-size: 0.875rem;
            font-weight: 500;
            text-align: center;
            border: none;
            border-radius: var(--border-radius);
            cursor: pointer;
            transition: var(--transition);
        }

        .btn-primary {
            background-color: var(--primary);
            color: white;
        }

        .btn-primary:hover {
            background-color: var(--primary-dark);
        }

        .btn-outline {
            background-color: transparent;
            border: 1px solid var(--primary);
            color: var(--primary);
        }

        .btn-outline:hover {
            background-color: var(--primary);
            color: white;
        }

        .btn-lg {
            padding: 14px 24px;
        }

        .btn-block {
            width: 100%;
        }

        .btn-group {
            display: flex;
            gap: 15px;
        }
        
        .stock-table-action{
        	display:flex;
        }
        

        /* Responsive Styles */
        @media (max-width: 992px) {
            .sidebar {
                width: 70px;
                overflow: hidden;
            }

            .sidebar-logo span,
            .sidebar-menu-item span {
                display: none;
            }

            .sidebar-logo {
                justify-content: center;
            }

            .sidebar-logo i {
                margin-right: 0;
            }

            .sidebar-menu-item {
                justify-content: center;
                padding: 15px;
            }

            .sidebar-menu-item i {
                margin-right: 0;
                font-size: 1.25rem;
            }

            .main-content {
                margin-left: 70px;
            }
        }

        @media (max-width: 768px) {
            .form-row {
                flex-direction: column;
                gap: 0;
            }
            
            .main-content {
                padding: 20px;
            }
        }

        @media (max-width: 576px) {
            .main-content {
                margin-left: 0;
                padding: 15px;
            }
            
            .sidebar {
                transform: translateX(-100%);
            }
            
            .sidebar.active {
                transform: translateX(0);
            }
            
            .toggle-sidebar {
                display: flex;
            }
            
            .page-header {
                flex-direction: column;
                align-items: flex-start;
                gap: 10px;
            }
        }

        /* Toggle Button */
        .toggle-sidebar {
            position: fixed;
            top: 20px;
            left: 20px;
            background-color: var(--primary);
            color: white;
            width: 40px;
            height: 40px;
            border-radius: 50%;
            display: none;
            align-items: center;
            justify-content: center;
            cursor: pointer;
            z-index: 1001;
            box-shadow: var(--shadow);
        }
        
        /* NEW TABLE STYLES - ONLY PART THAT'S CHANGED */
        .table-container {
            margin-top: 30px;
            overflow-x: auto;
            background-color: white;
            border-radius: var(--border-radius);
            box-shadow: var(--shadow);
            padding: 5px;
        }

        .stock-table {
            width: 100%;
            border-collapse: separate;
            border-spacing: 0;
            font-size: 0.875rem;
            color: var(--secondary);
        }

        .stock-table thead {
            background-color: rgba(67, 97, 238, 0.05);
        }

        .stock-table th {
            padding: 16px;
            text-align: left;
            font-weight: 600;
            color: var(--primary-dark);
            border-bottom: 2px solid var(--primary-light);
            position: sticky;
            top: 0;
            background-color: white;
            box-shadow: 0 1px 0 rgba(67, 97, 238, 0.1);
        }

        .stock-table td {
            padding: 14px 16px;
            border-bottom: 1px solid rgba(0, 0, 0, 0.05);
            transition: background-color 0.2s ease;
        }

        .stock-table tbody tr:hover {
            background-color: rgba(67, 97, 238, 0.03);
        }

        .stock-table tbody tr:last-child td {
            border-bottom: none;
        }

        /* Action buttons styling */
        .stock-table .update, 
        .stock-table .delete {
            padding: 8px 12px;
            border: none;
            border-radius: var(--border-radius);
            font-size: 0.75rem;
            font-weight: 500;
            cursor: pointer;
            transition: all 0.2s ease;
            margin-right: 5px;
        }

        .stock-table .update {
            background-color: var(--primary-light);
            color: white;
        }

        .stock-table .update:hover {
            background-color: var(--primary);
            box-shadow: 0 2px 5px rgba(67, 97, 238, 0.2);
        }

        .stock-table .delete {
            background-color: var(--danger);
            color: white;
        }

        .stock-table .delete:hover {
            background-color: #d21c31;
            box-shadow: 0 2px 5px rgba(231, 29, 54, 0.2);
        }

        /* Responsive table adjustments */
        @media (max-width: 768px) {
            .table-container {
                margin-top: 20px;
                border-radius: 6px;
            }
            
            .stock-table th,
            .stock-table td {
                padding: 12px 10px;
                font-size: 0.8rem;
            }
            
            .stock-table .update, 
            .stock-table .delete {
                padding: 6px 8px;
                font-size: 0.7rem;
            }
            
        }
    </style>
</head>
<body>
    <jsp:include page="SideBar.jsp" />

    <!-- Main Content -->
    <div class="main-content">
        <div class="page-header">
            <div>
                <h1 class="page-title">Staff Registration</h1>

            </div>
        </div>

        <div class="card">
            <div class="card-header">
                <h2 class="card-title">Register New Staff Member</h2>
                <p class="card-subtitle">Create a new staff account with appropriate role and permissions</p>
            </div>
            
            <form action="AdminStaffInsertServlet" method="post">
                <div class="form-row">
                    <div class="form-col">
                        <div class="form-group">
                            <label for="username" class="form-label">Full Name</label>
                            <input type="text" id="username" name="username" class="form-control" placeholder="Enter full name" required>
                        </div>
                    </div>
                    <div class="form-col">
                        <div class="form-group">
                            <label for="gmail" class="form-label">Email Address</label>
                            <input type="email" id="gmail" name="gmail" class="form-control" placeholder="Enter email address" required>
                        </div>
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-col">
                        <div class="form-group">
                            <label for="password" class="form-label">Password</label>
                            <input type="password" id="password" name="password" class="form-control" placeholder="Create password" required>
                        </div>
                    </div>
                    <div class="form-col">
                        <div class="form-group">
                            <label for="phone" class="form-label">Phone Number</label>
                            <input type="tel" id="phone" name="phone" class="form-control" placeholder="Enter phone number" required>
                        </div>
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-col">
                        <div class="form-group">
                            <label for="nic" class="form-label">National ID (NIC)</label>
                            <input type="text" id="nic" name="nic" class="form-control" placeholder="Enter NIC number" required>
                        </div>
                    </div>
                    <div class="form-col">
                        <div class="form-group">
                            <label for="role" class="form-label">Staff Role</label>
                            <select id="role" name="role" class="form-select" required>
                                <option value="" disabled selected>-- Select Role --</option>
                                <option value="admin">Stock Manager</option>
                                <option value="user">Cashier</option>
                                <option value="supplier">Supplier</option>
                            </select>
                        </div>
                    </div>
                </div>

                <div class="btn-group" style="margin-top: 20px;">
                    <button type="submit" class="btn btn-primary btn-lg">Register Staff</button>
                    <a href="StaffManagement.jsp" class="btn btn-outline">Cancel</a>
                </div>
            </form>
        </div>
        
        <div class="table-container">
            <table class="stock-table">
                <thead>
                    <tr>
                        <th>User Id</th>
                        <th>Name</th>
                        <th>Gmail</th>
                        <th>Password</th>
                        <th>Phone</th>
                        <th>Action</th>
                    </tr>
                </thead>
                <tbody>
                    <c:forEach var="user" items="${userList}" varStatus="status">
                        <tr>
                            <td>${status.index + 1}</td>
                            <td>${user.username}</td>
                            <td>${user.gmail}</td>
                            <td>${user.password}</td>
                            <td>${user.phone}</td>
                            <td>
                            	<div class="stock-table-action">
	                                <a href="UserUpdate.jsp?id=${user.id}&username=${user.username}&gmail=${user.gmail}&password=${user.password}&phone=${user.phone}&nic=${user.nic}&role=${user.role}">
	                                    <button class="update">Update</button>
	                                </a>
	                                <form action="DeleteUserServlet" method="get" style="display:inline;">
	                                    <input type="hidden" name="id" value="${user.id}"/>
	                                    <button class="delete">Delete</button>
	                                </form>
                                </div>
                            </td>
                        </tr>
                    </c:forEach>
                </tbody>
            </table>
        </div>
    </div>
    
    <div id="toast"
     style="position: fixed; top: 20px; right: 20px; z-index: 9999;
            background-color: #2ec4b6; color: white; padding: 14px 24px;
            border-radius: 8px; font-size: 0.9rem; box-shadow: 0 5px 10px rgba(0,0,0,0.1);
            opacity: 0; pointer-events: none; transition: opacity 0.3s ease;">
	</div>

    <!-- JavaScript -->
    <script>
	    function showToast(message, type = 'success') {
	        const toast = document.getElementById('toast');
	        toast.textContent = message;
	        toast.style.backgroundColor = type === 'success' ? '#2ec4b6' : '#e63946';
	        toast.style.opacity = 1;
	        toast.style.pointerEvents = 'auto';
	
	        setTimeout(() => {
	            toast.style.opacity = 0;
	            toast.style.pointerEvents = 'none';
	        }, 3000);
	    }
	
	    // Check URL parameter
	    const params = new URLSearchParams(window.location.search);
	    const status = params.get('status');
	    const message = params.get('message');
	    
	    if (status === 'success') {
	        showToast("✅ Staff registered successfully!", 'success');
	    }else if (status === 'nic_exists') {
	        showToast("⚠️ NIC already exists. Please use a different one.", 'error');
	    }else if (message === 'updated') {
	        showToast("✅ Staff updated successfully!", 'success');
	    }else if (message === 'error') {
	        showToast("❌ Update failed!", 'error');
	    }else if (message === 'deleted') {
	        showToast("✅ Staff deleted successfully!", 'success');
	    }else if (message === 'deleteerror') {
	        showToast("❌ Delete failed!", 'error');
	    }
	</script>
</body>
</html>