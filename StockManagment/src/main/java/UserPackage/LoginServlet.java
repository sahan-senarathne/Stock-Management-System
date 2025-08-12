package UserPackage;

import java.io.IOException;
import java.util.List;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;


@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;
       

	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		
		String gmail = request.getParameter("gmail");
		String password = request.getParameter("password");
		
		try {
			List<UserModel> userlogin = UserController.loginValidate(gmail, password);
			if(userlogin != null && !userlogin.isEmpty()) {
				UserModel user = userlogin.get(0);
                
                // Store user details in session
                HttpSession session = request.getSession();
                session.setAttribute("loggedUser", user);
                session.setAttribute("userRole", user.getRole());
                System.out.println("User role is: " + user.getRole());

                if ("admin".equalsIgnoreCase(user.getRole()) || "stockmanager".equalsIgnoreCase(user.getRole())) {
                    response.sendRedirect("Home.jsp");
                } else if("user".equalsIgnoreCase(user.getRole())) {
                    response.sendRedirect("/StockManagment/GetAllServlet"); 
                }else {
                	response.sendRedirect("supplier/Supplier.jsp"); 
                }
			}
			else {
				response.getWriter().println("<script type='text/javascript'>"
		                + "alert('Invalid Credintials. Please Try Again');"
		                + "window.location.href = 'Login.jsp';"
		                + "</script>");
			}
			request.setAttribute("userlogin", userlogin);
			
		}catch(Exception e){
			e.printStackTrace();
		}
	}

}
