<%@ page import="java.util.List" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page import="StockManagmentPackage.StockModel" %>
<%@ page import="StockManagmentPackage.StockController" %>
<%@ page import="UserPackage.UserModel" %>

<%
    UserModel user = (UserModel) session.getAttribute("loggedUser");
    if (user == null) {
        out.println("<p style='color:red;'>Session is null. User not logged in.</p>");
        return;
    } else {
       
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf/2.5.1/jspdf.umd.min.js"></script>
	<script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf-autotable/3.5.25/jspdf.plugin.autotable.min.js"></script>
    <title>Stock Management System</title>
    <style>
        * {
            margin: 0;
            padding: 0;
        }
        .wrapper {
		    display: flex;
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
        
        .searchBar{
        	width:10rem;
        	height: 2rem;
        	border: 2px solid #ccc;
        	padding: 10px;
        	border-radius: 5px;
        
        }
        
        .searchBar:focus {
            outline: none;
            border-color: #3498db;
            box-shadow: 0 0 5px rgba(52, 152, 219, 0.3);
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
		
		
		button {
		    border: none; 
		    color: white;
		    padding: 10px 20px; 
		    text-align: center;
		    font-size: 16px;
		    margin: 5px 0;
		    cursor: pointer;
		    border-radius: 5px;
		    
		}
		
		button.update {
		    background-color: #008CBA; 
		    
		}
		
		button.delete {
		    background-color: #f44336; 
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
        
        

        
    </style>
    
</head>
<body>

    <div class="wrapper">
        <%@ include file="SideBar.jsp" %>

    <div class="main-content">
        <h2 class="page-header">Stock Management System</h2>

        <form class="stock-form" action="InsertServlet" method="post">
            <div class="form-group">
                <label for="name">Stock Name</label>
                <input 
                    type="text" 
                    id="name" 
                    name="name" 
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
                    placeholder="Enter price" 
                    step="0.01" 
                    required
                    min="0"
                >
            </div>
            
            <input type="hidden" name="user_id" value="${userId}"> 

            <button type="submit" class="submit-btn">Add Stock</button>
        </form>
        
        

        <div class="table-container">
        	<input class="searchBar" type="text" id="searchInput" placeholder="Search Here...">
        	<button onclick="downloadStockPDF()" style="background-color: green;">Download Stock PDF</button>
		    <table class="stock-table">
		        <thead>
		            <tr>
		                <th>Stock Id</th>
		                <th>Name</th>
		                <th>Category</th>
		                <th>Quantity</th>
		                <th>Price</th>
		                <th>Action</th>
		                <th>Notify</th>
		            </tr>
		        </thead>
		        <tbody>
		            <c:forEach var="stocks" items="${allStock}" varStatus="status">
		                <tr>
		                    <td>${status.index + 1}</td>
		                    <td>${stocks.name}</td>
		                    <td>${stocks.category}</td>
		                    <td>${stocks.quantity}</td>
		                    <td>${stocks.price}</td>
		                    
		                    <td>
		                    <a href="Update.jsp?id=${stocks.id}&name=${stocks.name}&category=${stocks.category}&quantity=${stocks.quantity}&price=${stocks.price}">		                    
		                    	<button class="update">Update</button>		                    			                    	
		                    </a>
		                    
		                    <form action="DeleteServlet" method="post">	
		                    <input type="hidden" name="id" value="${stocks.id}"/>
		                    <input type="hidden" name="user_id" value="${userId}">		           
		                    	<button  class="delete">Delete</button>		                    	
	                    	</form> 	                    			                    
		                    </td>		                    
	                    	<c:choose>
							   <c:when test="${stocks.quantity lt 5}">
							       <td style="color: red; font-weight: bold;">Low Stock</td>
							   </c:when>
							   <c:otherwise>
							       <td>Available</td>
							   </c:otherwise>
							</c:choose>	
		                </tr>
		            </c:forEach>
		        </tbody>
		    </table>
		</div>
    </div>
    </div>
    <script>
	    function searchTable(){
	    	var input, filter, table, tr, td, i, j, txtValue;
	    	input = document.getElementById("searchInput");
	    	filter = input.value.toUpperCase();
	    	table = document.querySelector("table");
	    	tr= table.getElementsByTagName("tr");
	    	
	    	for (i=0; i < tr.length; i++){
	    		td = tr[i].getElementsByTagName("td");
	    		
	    		for (j = 0; j < td.length; j++) {
	    			txtValue = td[j].textContent || td[j].innerText;
	    			if(txtValue.toUpperCase().indexOf(filter) > -1){
	    				tr[i].style.display = "";
	    				break;
	    			}
	    			else{
	    				tr[i].style.display = "none";
	    			}
	    			
	    		}
	    	}
	    }
    	document.getElementById("searchInput").addEventListener("input", searchTable);
    	
   	  async function downloadStockPDF() {
   		    const { jsPDF } = window.jspdf;
   		    const doc = new jsPDF();

   		    doc.setFontSize(18);
   		    doc.text("Stock List", 14, 22);

   		    const rows = [];
   		    const table = document.querySelector(".stock-table tbody");
   		    const tr = table.querySelectorAll("tr");

   		    tr.forEach(row => {
   		      const cols = row.querySelectorAll("td");
   		      const rowData = [];
   		      for (let i = 0; i < cols.length - 2; i++) {
   		        rowData.push(cols[i].innerText.trim());
   		      }
   		      rows.push(rowData);
   		    });

   		    doc.autoTable({
   		      head: [["ID", "Name", "Category", "Quantity", "Price"]],
   		      body: rows,
   		      startY: 30,
   		    });

   		    doc.save("stock_list.pdf");
   		  }
    </script>  
    
    
</body>
</html>