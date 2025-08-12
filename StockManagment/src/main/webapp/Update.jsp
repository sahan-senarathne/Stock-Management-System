<%@ page import="java.util.List" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page import="UserPackage.UserModel" %>

<%
    UserModel user = (UserModel) session.getAttribute("loggedUser");
    if (user == null) {
        out.println("<p style='color:red;'>Session is null. User not logged in.</p>");
        return;
    } else {
        out.println("<p style='color:green;'>User Role (session): " + user.getRole() + "</p>");
    }
%>


<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Stock Management System</title>
    <style>
        * {
            margin: 0;
            padding: 0;
        }

        .page-header {
            text-align: center;
            margin-bottom: 30px;
            color: #2c3e50;
        }
        
        body {
            font-family: 'Inter', sans-serif;
            background-color: var(--background-color);
            color: var(--text-color);
        }

        .stock-form {
            display: grid;
            gap: 15px;
        }

        .form-group {
            display: flex;
            flex-direction: column;
        }
        
        .container {
            max-width: 800px;
            margin: 0 auto;
            background-color: white;
            padding: 30px;
            border-radius: 10px;
            box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
        }

        .form-group label {
            margin-bottom: 5px;
            color: #34495e;
            font-weight: 600;
        }

        .form-group input {
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 16px;
            transition: border-color 0.3s ease;
        }

        .form-group input:focus {
            outline: none;
            border-color: #3498db;
            box-shadow: 0 0 5px rgba(52, 152, 219, 0.3);
        }

        .submit-btn {
            background-color: #3498db;
            color: white;
            border: none;
            padding: 12px 20px;
            border-radius: 5px;
            cursor: pointer;
            font-size: 16px;
            transition: background-color 0.3s ease;
            margin-top: 10px;
        }

        .submit-btn:hover {
            background-color: #2980b9;
        }

        .stock-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 30px;
            box-shadow: 0 2px 3px rgba(0, 0, 0, 0.1);
        }

        .stock-table thead {
            background-color: #f1f4f3;
        }

        .stock-table th, 
        .stock-table td {
            padding: 12px;
            text-align: center;
            border: 1px solid #e0e4e3;
        }

        .stock-table th {
            color: #2c3e50;
            font-weight: 600;
        }

        .stock-table tr:nth-child(even) {
            background-color: #f9f9f9;
        }

        .stock-table tr:hover {
            background-color: #f0f0f0;
        }
        .table-container {
		    height: 300px;
		    margin-top: 50px; 
		    overflow-y: auto;
 			overflow-x: hidden;
		}
		
		.stock-table {
		    width: 100%;
		    border-collapse: collapse;
		}

        @media screen and (max-width: 600px) {
            .container {
                padding: 20px;
            }

            .stock-form {
                grid-template-columns: 1fr;
            }

            .submit-btn {
                width: 100%;
            }
            
        }
        
        .wrapper {
    display: flex;
}

        
    </style>
    
</head>
<body>

    <div class="wrapper">
        <%@ include file="SideBar.jsp" %>

    <div class="main-content">
        <h2 class="page-header">Stock Management System</h2>

        <%
		    String stockId = request.getParameter("id");
		    String stockName = request.getParameter("name");
		    String stockCategory = request.getParameter("category");
		    String stockQuantity = request.getParameter("quantity");
		    String stockPrice = request.getParameter("price");
		    boolean isUpdating = stockId != null;
		%>

		<form class="stock-form" action="UpdateServlet" method="post">
		
			<input type="hidden" name="id" value="<%=stockId%>" /> 
			<input type="hidden" name="user_id" value="<%= user.getId() %>">
		
		    <div class="form-group">
		        <label for="name">Stock Name</label>
		        <input 
		            type="text" 
		            id="name" 
		            name="name" 
		            value="<%=stockName%>" 
		            placeholder="Enter stock name" 
		            required
		        >
		    </div>
		
		    <div class="form-group">
		        <label for="category">Category</label>
		        <input 
		            type="text" 
		            id="category" 
		            name="category" 
		            value="<%=stockCategory %>" 
		            placeholder="Enter category" 
		            required
		        >
		    </div>
		
		    <div class="form-group">
		        <label for="quantity">Quantity</label>
		        <input 
		            type="number" 
		            id="quantity" 
		            name="quantity" 
		            value="<%=stockQuantity%>" 
		            placeholder="Enter quantity" 
		            required
		            min="0"
		        >
		    </div>
		
		    <div class="form-group">
		        <label for="price">Price</label>
		        <input 
		            type="number" 
		            id="price" 
		            name="price" 
		            value="<%=stockPrice%>" 
		            placeholder="Enter price" 
		            step="0.01" 
		            required
		            min="0"
		        >
		    </div>
		
		    <button type="submit" class="submit-btn">
		        Update Stock
		    </button>
    
    	</form>
      </div>
    </div>
</body>
</html>