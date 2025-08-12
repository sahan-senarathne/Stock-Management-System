package StockManagmentPackage;

import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import UserPackage.UserModel;

@WebServlet("/GetAllServlet")
public class GetAllServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	protected void doGet(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {

		// Get user from session
		HttpSession session = request.getSession(false);
		UserModel userId = (UserModel) session.getAttribute("loggedUser");

		if (userId == null) {
			response.getWriter().write("<script type='text/javascript'>"
					+ "alert('You must be logged in!');"
					+ "window.location.href = 'Login.jsp';"
					+ "</script>");
			return;
		}

		List<StockModel> stocks;

		// ✅ Admin and Stock Manager go to stock.jsp
		if ("admin".equalsIgnoreCase(userId.getRole()) || "stockmanager".equalsIgnoreCase(userId.getRole())) {
			stocks = StockController.getAllStock(userId);
			request.setAttribute("allStock", stocks);
			request.getRequestDispatcher("stock.jsp").forward(request, response);

		// ✅ Normal user goes to user home
		} else if ("user".equalsIgnoreCase(userId.getRole())) {
			stocks = StockController.getVisibleStockForUser();
			request.setAttribute("allStock", stocks);
			request.getRequestDispatcher("user/UserHome.jsp").forward(request, response);

		// ❌ Anyone else = invalid role
		} else {
			response.getWriter().write("<script type='text/javascript'>"
					+ "alert('Invalid user role!');"
					+ "window.location.href = 'Login.jsp';"
					+ "</script>");
		}
	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response)
			throws ServletException, IOException {
		doGet(request, response);
	}
}
