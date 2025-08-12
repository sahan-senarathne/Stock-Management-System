package UserPackage;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/DeleteUserServlet")
public class UserDeleteServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        boolean isDeleted = UserController.deleteUser(id);

        if (isDeleted) {
            response.sendRedirect("GetAllUsersServlet?message=deleted");
        } else {
            response.sendRedirect("GetAllUsersServlet?message=deleteerror");
        }
    }
}
