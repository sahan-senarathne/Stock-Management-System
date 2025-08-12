<%@ page import="UserPackage.UserModel" %>
<%@ page import="javax.servlet.http.HttpSession" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<%@ page import="StockManagmentPackage.StockModel" %>
<%
    HttpSession sessionObj = request.getSession(false);
    UserModel user = (sessionObj != null) ? (UserModel) sessionObj.getAttribute("loggedUser") : null;
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>QuickSell - Cashier Panel</title>
    <link href="https://fonts.googleapis.com/css2?family=Inter:wght@300;400;600&display=swap" rel="stylesheet">
    <script src="https://cdnjs.cloudflare.com/ajax/libs/jspdf/2.5.1/jspdf.umd.min.js"></script>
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

        .sale-form {
            display: flex;
            flex-direction:column;
            margin-bottom: 30px;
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

        .form-group input, .form-group select {
            padding: 10px;
            border: 1px solid #ddd;
            border-radius: 5px;
            font-size: 16px;
            transition: border-color 0.3s ease;
        }

        .form-group input:focus, .form-group select:focus {
            outline: none;
            border-color: #3498db;
            box-shadow: 0 0 5px rgba(52, 152, 219, 0.3);
        }

        .cart-actions {
            display: flex;
            gap: 10px;
            margin-top: 10px;
        }

        .add-to-cart-btn {
            background-color: #2ecc71;
            color: white;
            border: none;
            padding: 12px 20px;
            border-radius: 5px;
            cursor: pointer;
            font-size: 16px;
            transition: background-color 0.3s ease;
        }

        .checkout-btn {
            background-color: #3498db;
            color: white;
            border: none;
            padding: 12px 20px;
            border-radius: 5px;
            cursor: pointer;
            font-size: 16px;
            transition: background-color 0.3s ease;
            flex-grow: 1;
        }

        .add-to-cart-btn:hover {
            background-color: #27ae60;
        }

        .checkout-btn:hover {
            background-color: #2980b9;
        }
        
        .searchBar {
            width: 100%;
            height: 2rem;
            border: 2px solid #ccc;
            padding: 10px;
            border-radius: 5px;
            margin-bottom: 15px;
        }
        
        .searchBar:focus {
            outline: none;
            border-color: #3498db;
            box-shadow: 0 0 5px rgba(52, 152, 219, 0.3);
        }

        .cart-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 15px;
            box-shadow: 0 2px 3px rgba(0, 0, 0, 0.1);
        }

        .cart-table thead {
            background-color: #f1f4f3;
        }

        .cart-table th, 
        .cart-table td {
            padding: 12px;
            text-align: center;
            border: 1px solid #e0e4e3;
        }

        .cart-table th {
            color: #2c3e50;
            font-weight: 600;
        }

        .cart-table tr:nth-child(even) {
            background-color: #f9f9f9;
        }

        .cart-table tr:hover {
            background-color: #f0f0f0;
        }

        .table-container {
            height: 300px;
            margin-top: 20px; 
            overflow-y: auto;
            overflow-x: hidden;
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
		
        button.remove {
            background-color: #f44336; 
        }
        
        button.update-qty {
            background-color: #008CBA; 
        }
        
        .total-section {
            display: flex;
            justify-content: space-between;
            margin-top: 20px;
            padding: 15px;
            background-color: #f8f9fa;
            border-radius: 5px;
            font-size: 18px;
        }
        
        .total-label {
            font-weight: 600;
        }
        
        .total-amount {
            font-weight: 700;
            color: #2c3e50;
        }
        
        .dashboard-header {
            margin-bottom: 20px;
            padding: 20px;
            background-color: #f8f9fa;
            border-radius: 5px;
        }
        
        .cashierSection{
        	width:100%;
        	display: flex;
        	flex-direction: row;
        	gap: 8px;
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

            .sale-form {
                grid-template-columns: 1fr;
            }

            .cart-actions {
                flex-direction: column;
            }
            
            .add-to-cart-btn, .checkout-btn {
                width: 100%;
            }
        }
    </style>
</head>
<body>
    <div class="wrapper">
        <jsp:include page="SideBar.jsp" />
        <div class="main-content">
            <div class="dashboard-header">
                <div class="welcome-text">
                    <h2>Welcome, <% if (user != null) { out.print(user.getUsername()); } else { out.print("Guest"); } %>!</h2>
                    <p>Cashier Panel - Process sales quickly and efficiently</p>
                </div>
            </div>
            
            
            <!-- Product Search and Selection Form -->
                <form class="sale-form" action="UpdateServlet" method="post">
                <input type="hidden" id="stockId" name="id">
                <input type="hidden" name="isSale" value="true">
                <input type="hidden" id="maxStock" name="maxStock">
                	<div class="cashierSection">
                	
	                    <div class="form-group">
	                        <label for="productName">Product</label>
	                        <input type="text" id="searchInput" placeholder="Search Here...">
	                        
	                    </div>
	                    <div class="form-group">
	                        <label for="quantity">Quantity</label>
	                        <input type="number" id="quantity" name="quantity" min="1" value="1" required>
	                    </div>
	                    
	                    <div class="form-group">
	                        <label for="price">Price</label>
	                        <input type="number" id="price" name="price" required>
	                    </div>	                  
                    </div>
                    <div class="cart-actions">
                    	<button type="submit" class="checkout-btn">Complete Sale</button>
                	</div>
                	
                </form>
                
                <div class="total-section">
                    <span class="total-label">Total Amount:</span>
                    <span class="total-amount" id="totalAmount">LKR : 0.00</span>
                </div>
                
                <div class="table-container">
        	
		    <table class="stock-table">
		        <thead>
		            <tr>
		                <th>Stock Id</th>
		                <th>Name</th>
		                <th>Category</th>
		                <th>Quantity</th>
		                <th>Price</th>
		            </tr>
		        </thead>
		        <tbody>
		            <c:forEach var="stocks" items="${allStock}" >
		                <tr>
		                    <td>${stocks.id}</td>
		                    <td>${stocks.name}</td>
		                    <td>${stocks.category}</td>
		                    <td>${stocks.quantity}</td>
		                    <td>${stocks.price}</td>   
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
    	
    	
    	document.querySelector(".sale-form").addEventListener("submit", function (e) {
            const stockId = document.getElementById("stockId").value;
            if (!stockId) {
                alert("Please select a product from the table before submitting the sale.");
                e.preventDefault(); // Stop form submission
            }
        });

    	document.addEventListener("DOMContentLoaded", function () {
            const rows = document.querySelectorAll(".stock-table tbody tr");
            const quantityInput = document.getElementById("quantity");
            const priceInput = document.getElementById("price");
            const maxStockInput = document.getElementById("maxStock");
            

            rows.forEach(row => {
                row.addEventListener("click", function () {
                    const stockId = this.cells[0].innerText;
                    const name = this.cells[1].innerText;
                    const price = parseFloat(this.cells[4].innerText);
                    const stockQty = parseInt(this.cells[3].innerText);

                    document.getElementById("searchInput").value = name;
                    priceInput.value = price;
                    document.getElementById("stockId").value = stockId;
                    maxStockInput.value = stockQty;
                    quantityInput.max = stockQty;

                    updateTotalAmount(price, quantityInput.value);
                });
            });

            quantityInput.addEventListener("input", function () {
                updateTotalAmount(priceInput.value, quantityInput.value);
            });

            priceInput.addEventListener("input", function () {
                updateTotalAmount(priceInput.value, quantityInput.value);
            });
        });
    	
    	function updateTotalAmount(price, quantity) {
            const total = (parseFloat(price) * parseInt(quantity || 0)).toFixed(2);
            document.getElementById("totalAmount").innerText = "LKR : " + total;
        }
    	
    	
	</script>
</body>
</html>