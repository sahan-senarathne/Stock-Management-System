package StockManagmentPackage;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import UserPackage.UserModel;

@WebServlet("/DeleteServlet")
public class DeleteServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		String id = request.getParameter("id");
		//get user id from a session
		HttpSession session = request.getSession();
		UserModel userId = (UserModel) session.getAttribute("loggedUser");
		
		if (userId == null || !"admin".equalsIgnoreCase(userId.getRole())) {
            response.getWriter().write("<script type='text/javascript'>"
                + "alert('Only admin users can delete stock!');"
                + "window.location.href = 'Login.jsp';"
                + "</script>");
            return;
        }
		
		boolean isTrue;
		isTrue = StockController.deletedata(id, userId);
		
		if(isTrue) {
			response.getWriter().write("<script type='text/javascript'>"
	                + "alert('Data Delete Successful');"
	                + "window.location.href = 'GetAllServlet';"
	                + "</script>");
		}
		else {
			RequestDispatcher dis2 =request.getRequestDispatcher("wrong.jsp");
			dis2.forward(request, response);
		} 
	}

}
