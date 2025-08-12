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
import com.itextpdf.text.*;
import com.itextpdf.text.pdf.*;


import UserPackage.UserModel;

@WebServlet("/UpdateServlet")
public class UpdateServlet extends HttpServlet {
	private static final long serialVersionUID = 1L;

	
	
	protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {

	}

	protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
		String id = request.getParameter("id");
		String name= request.getParameter("name");
		String category= request.getParameter("category");
		String quantity= request.getParameter("quantity");
		String price= request.getParameter("price");
		String isSale = request.getParameter("isSale");
		
		//get user id from a session
		HttpSession session = request.getSession(false);
		UserModel userId = (UserModel) session.getAttribute("loggedUser");
		
		if (userId == null) {
			response.getWriter().write("<script type='text/javascript'>"
                + "alert('Please login first.');"
                + "window.location.href = 'Login.jsp';"
                + "</script>");
			return;
		}
		
		boolean isSuccess;

        if ("true".equals(isSale)) {
            // Cashier can update only quantity
            isSuccess =StockController.reduceStockQuantity(id, quantity);
           
            

            if (isSuccess) {
            	response.setContentType("application/pdf");
                response.setHeader("Content-Disposition", "attachment; filename=sale_invoice.pdf");
                
                try {

                Document document = new Document(PageSize.A7); 
                PdfWriter.getInstance(document, response.getOutputStream());
                document.open();
                document.add(new Paragraph("QuickSell - Sale Invoice"));
                document.add(new Paragraph("Date: " + java.time.LocalDate.now()));
                document.add(new Paragraph("Sold by: " + userId.getUsername()));
                document.add(new Paragraph("Stock ID: " + id));
                document.add(new Paragraph("Quantity Sold: " + quantity));
                document.add(new Paragraph("Unit Price: LKR " + price));
                double total = Double.parseDouble(price) * Integer.parseInt(quantity);
                document.add(new Paragraph("Total: LKR " + total));
                document.close();
                
                }catch (DocumentException e) {
                	e.printStackTrace();
                    throw new ServletException("Error generating PDF", e);
                }
                return;
            } else {
                response.getWriter().write("<script type='text/javascript'>"
                    + "alert('Failed to update quantity.');"
                    + "window.location.href = 'GetAllServlet';"
                    + "</script>");
            }
        }else {
            // Admin flow: full stock update
        	if (!"admin".equalsIgnoreCase(userId.getRole()) &&
    		    !"stockmanager".equalsIgnoreCase(userId.getRole())) {

    		    response.getWriter().write("<script type='text/javascript'>"
    		        + "alert('Only admin or stock manager can update stock.');"
    		        + "window.location.href = 'Login.jsp';"
    		        + "</script>");
    		    return;
    		}

            isSuccess = StockController.updatedata(id, name, category, quantity, price, userId);

            if (isSuccess) {
                List<StockModel> allStock = StockController.getAllStock(userId);
                request.setAttribute("allStock", allStock);
                response.getWriter().write("<script type='text/javascript'>"
                    + "alert('Stock updated successfully.');"
                    + "window.location.href = 'GetAllServlet';"
                    + "</script>");
            } else {
                RequestDispatcher dis2 = request.getRequestDispatcher("wrong.jsp");
                dis2.forward(request, response);
            }
        }
	}

}
