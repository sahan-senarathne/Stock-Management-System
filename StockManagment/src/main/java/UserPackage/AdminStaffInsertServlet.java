package UserPackage;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

@WebServlet("/AdminStaffInsertServlet")
public class AdminStaffInsertServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String username = request.getParameter("username");
        String gmail = request.getParameter("gmail");
        String password = request.getParameter("password");
        String phone = request.getParameter("phone");
        String nic = request.getParameter("nic");
        String role = request.getParameter("role"); // admin-selected role
        
        if (!UserController.isNicUnique(nic)) {
            response.sendRedirect("GetAllUsersServlet?status=nic_exists");
            return;
        }

        boolean isTrue = UserController.insertStaff(username, gmail, password, phone, nic, role);

        if (isTrue) {
//            response.getWriter().write("<script>alert('Staff Registered Successfully'); window.location='GetAllUsersServlet';</script>");
            response.sendRedirect("GetAllUsersServlet?status=success");
        } else {
            response.getWriter().write("<script>alert('Error! Staff Not Added'); window.history.back();</script>");
        }
    }
}
