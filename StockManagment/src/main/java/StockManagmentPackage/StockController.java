package StockManagmentPackage;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import UserPackage.UserModel;

public class StockController {
	
	//Connect to Database
	private static boolean isSuccess;
	private static Connection con = null;
	private static PreparedStatement stmt = null;
	private static ResultSet rs = null;
	
	private static boolean hasStockAccess(UserModel user) {
		if (user != null) {
	        System.out.println("Logged in role: " + user.getRole());
	    }
	    return user != null && (
	        "admin".equalsIgnoreCase(user.getRole()) || 
	        "stockmanager".equalsIgnoreCase(user.getRole())
	    );
	    
	}
	
	
	
	//Insert Data Function
	public static boolean insertdata(String name, String category, String quantity, String price, UserModel userId) {
		boolean isSuccess = false;
		if (!hasStockAccess(userId)) return false;
		
		
		try {
			//DB CONNECT CALL
			con = DBconnection.getConnection();
			
			//SQL QUERY using PreparedStatement
			String sql = "INSERT INTO stock (name, category, quantity, price, user_id) VALUES(?, ?, ?, ?, ?)";
			stmt = con.prepareStatement(sql);
			stmt.setString(1, name);
			stmt.setString(2, category);
			stmt.setString(3, quantity);
			stmt.setString(4, price);
			stmt.setInt(5, userId.getId()); // Use userId.getId() instead of userId

			int rs = stmt.executeUpdate();
			if (rs > 0) {
				isSuccess = true;
			} else {
				isSuccess = false;
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return isSuccess;
	}
	
	//Get By Id
	public static List<StockModel> getById(String Id, UserModel userId) {
		//Convert our Id to  the integer
		int convertedID = Integer.parseInt(Id); 
		
		ArrayList<StockModel> stock = new ArrayList<>(); 
		if (!hasStockAccess(userId)) return stock;
		
		try {
			//Database Connection
			con = DBconnection.getConnection();
			
			//DB Query using PreparedStatement
			String sql = "SELECT * FROM stock WHERE id = ?";
			stmt = con.prepareStatement(sql);
			stmt.setInt(1, convertedID);

			rs = stmt.executeQuery();
			
			while (rs.next()) {
				int id = rs.getInt(1);
				String name = rs.getString(2);
				String category = rs.getString(3);
				String quantity = rs.getString(4);
				String price = rs.getString(5);
				String retrievedUserId = rs.getString(6);
				
				StockModel sm = new StockModel(id, name, category, quantity, price, retrievedUserId);
				stock.add(sm);
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return stock;
	}
	
	//Get All Stock for a specific user
	public static List<StockModel> getAllStock(UserModel userId) {
		ArrayList<StockModel> stocks = new ArrayList<>();
		if (!hasStockAccess(userId)) return stocks;
		
		try {
			//Database Connection
			con = DBconnection.getConnection();
			
			//DB Query using PreparedStatement
			String sql = "SELECT * FROM stock";
			stmt = con.prepareStatement(sql);

			rs = stmt.executeQuery();
			
			while (rs.next()) {
				int id = rs.getInt(1);
				String name = rs.getString(2);
				String category = rs.getString(3);
				String quantity = rs.getString(4);
				String price = rs.getString(5);
				String retrievedUserId = rs.getString(6);
				
				StockModel sm = new StockModel(id, name, category, quantity, price, retrievedUserId);
				stocks.add(sm);
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return stocks;
	}
	
	//Update Data
	public static boolean updatedata(String id, String name, String category, String quantity, String price, UserModel userId) {
		isSuccess = false;
		if (!hasStockAccess(userId)) return false;
		try {
			//Database Connection
			con = DBconnection.getConnection();
			
			// DB Query using PreparedStatement
			String sql = "UPDATE stock SET name=?, category=?, quantity=?, price=? WHERE id=?";
			stmt = con.prepareStatement(sql);
			stmt.setString(1, name);
			stmt.setString(2, category);
			stmt.setString(3, quantity);
			stmt.setString(4, price);
			stmt.setInt(5, Integer.parseInt(id));  // Convert id to integer

			int rs = stmt.executeUpdate();
			
			if (rs > 0) {
				isSuccess = true;
			} else {
				isSuccess = false;
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return isSuccess;
	}
	
	//Delete Data
	public static boolean deletedata(String id, UserModel userId) {
		int convID = Integer.parseInt(id);
		if (!hasStockAccess(userId)) return false;
		
		try {
			//Database Connection
			con = DBconnection.getConnection();
			
			//DB Query using PreparedStatement
			String sql = "DELETE FROM stock WHERE id=?";
			stmt = con.prepareStatement(sql);
			stmt.setInt(1, convID);

			int rs = stmt.executeUpdate();
			
			if (rs > 0) {
				isSuccess = true;
			} else {
				isSuccess = false;
			}
		} catch (Exception e) {
			e.printStackTrace();
		}
		return isSuccess;
	}
	
	//Access stock by user
	public static List<StockModel> getVisibleStockForUser() {
	    ArrayList<StockModel> stocks = new ArrayList<>();
	    try {
	        con = DBconnection.getConnection();
	        String sql = "SELECT * FROM stock";
	        stmt = con.prepareStatement(sql);
	        rs = stmt.executeQuery();

	        while (rs.next()) {
				int id = rs.getInt(1);
				String name = rs.getString(2);
				String category = rs.getString(3);
				String quantity = rs.getString(4);
				String price = rs.getString(5);
				String retrievedUserId = rs.getString(6);
				
				StockModel sm = new StockModel(id, name, category, quantity, price, retrievedUserId);
				stocks.add(sm);
			}
	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return stocks;
	}
	
	
	public static boolean reduceStockQuantity(String stockId, String soldQuantityStr) {
	    boolean isSuccess = false;

	    try {
	        int soldQuantity = Integer.parseInt(soldQuantityStr);
	        con = DBconnection.getConnection();

	        // First check current quantity
	        String checkSql = "SELECT quantity FROM stock WHERE id = ?";
	        stmt = con.prepareStatement(checkSql);
	        stmt.setString(1, stockId);
	        rs = stmt.executeQuery();

	        if (rs.next()) {
	            int currentQty = rs.getInt("quantity");
	            if (soldQuantity > currentQty) {
	                System.out.println("Insufficient stock. Available: " + currentQty + ", Requested: " + soldQuantity);
	                return false;  // Prevent reducing to negative
	            }

	            // Update stock now
	            String updateSql = "UPDATE stock SET quantity = quantity - ? WHERE id = ?";
	            stmt = con.prepareStatement(updateSql);
	            stmt.setInt(1, soldQuantity);
	            stmt.setString(2, stockId);
	            int rowsUpdated = stmt.executeUpdate();
	            isSuccess = rowsUpdated > 0;
	        }

	    } catch (Exception e) {
	        e.printStackTrace();
	    }
	    return isSuccess;
	}

	
	

}


