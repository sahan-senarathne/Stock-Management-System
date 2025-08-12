package UserPackage;

import java.io.IOException;
import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/UserInsertServlet")
public class UserInsertServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		String username = request.getParameter("username");
		String gmail = request.getParameter("gmail");
		String password = request.getParameter("password");
		String phone = request.getParameter("phone");
		String nic = request.getParameter("nic");

		boolean isTrue = UserController.insertdata(username, gmail, password, phone, nic);

		if (isTrue) {
			response.getWriter().write("<script type='text/javascript'>"
					+ "alert('Registration Successful! Please login.');"
					+ "window.location.href = 'Login.jsp';"
					+ "</script>");
		} else {
			// Redirect back to Register.jsp with an error message
			request.setAttribute("error", "NIC already exists or registration failed. Please try again.");
			RequestDispatcher dis2 = request.getRequestDispatcher("Register.jsp");
			dis2.forward(request, response);
		}
	}
}
