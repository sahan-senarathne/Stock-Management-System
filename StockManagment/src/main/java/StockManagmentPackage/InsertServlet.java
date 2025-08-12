package StockManagmentPackage;

import java.io.IOException;
import java.util.List;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import UserPackage.UserModel;


@WebServlet("/InsertServlet")
public class InsertServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
	
		String name= request.getParameter("name");
		String category= request.getParameter("category");
		String quantity= request.getParameter("quantity");
		String price= request.getParameter("price");
		
		//get user id from a session
		HttpSession session = request.getSession(false);
		UserModel userId = (UserModel) session.getAttribute("loggedUser");
		
		
		if (userId == null || !"admin".equalsIgnoreCase(userId.getRole())) {
			// Redirect to login if user is not logged in
			response.getWriter().write("<script type='text/javascript'>"
	                + "alert('Only admin users can add stock!');"
	                + "window.location.href = 'Login.jsp';"
	                + "</script>");
			return;
		}
		
		
		
		boolean isTrue;
		
		isTrue = StockController.insertdata(name, category, quantity, price, userId);
		
		if(isTrue == true) {
			List<StockModel> stocks = StockController.getAllStock(userId);
			request.setAttribute("allStock", stocks);
			response.getWriter().write("<script type='text/javascript'>"
	                + "alert('Data Insert Successful');"
	                + "window.location.href = 'GetAllServlet';"
	                + "</script>");
			
		}
		else {
			RequestDispatcher dis2 =request.getRequestDispatcher("wrong.jsp");
			dis2.forward(request, response);
		} 
	}

}
