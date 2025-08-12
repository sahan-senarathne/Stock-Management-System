package UserPackage;

import javax.servlet.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;
import java.io.IOException;

@WebServlet("/UserUpdateServlet")
public class UserUpdateServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        String username = request.getParameter("username");
        String gmail = request.getParameter("gmail");
        String password = request.getParameter("password");
        String phone = request.getParameter("phone");
        String role = request.getParameter("role");
        String nic = request.getParameter("nic");

        boolean isSuccess = UserController.updateUser(id, username, gmail, password, phone, role, nic);

        if (isSuccess) {
            response.sendRedirect("GetAllUsersServlet?message=updated");
        } else {
            response.sendRedirect("GetAllUsersServlet?message=error");
        }
    }
}
