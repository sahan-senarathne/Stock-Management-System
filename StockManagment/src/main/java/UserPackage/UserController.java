package UserPackage;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

public class UserController {

    private static boolean isSuccess;
    private static Connection con = null;
    private static PreparedStatement stmt = null;
    private static ResultSet rs = null;

    // Check for unique NIC
    public static boolean isNicUnique(String nic) {
        try (Connection con = DBconnection.getConnection();
             PreparedStatement stmt = con.prepareStatement("SELECT COUNT(*) FROM user WHERE nic = ?")) {
            stmt.setString(1, nic);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1) == 0;
                }
            }
        } catch (Exception e) {
            System.out.println("Error checking NIC uniqueness: " + e.getMessage());
        }
        return false;
    }

    // Supplier Registration (default role = "supplier")
    public static boolean insertdata(String username, String gmail, String password, String phone, String nic) {
        isSuccess = false;

        if (!isNicUnique(nic)) {
            System.out.println("NIC already exists: " + nic);
            return false;
        }

        try {
            con = DBconnection.getConnection();
            String sql = "INSERT INTO user (username, gmail, password, phone, role, nic) VALUES (?, ?, ?, ?, ?, ?)";
            stmt = con.prepareStatement(sql);
            stmt.setString(1, username);
            stmt.setString(2, gmail);
            stmt.setString(3, password);
            stmt.setString(4, phone);
            stmt.setString(5, "supplier"); // Default role
            stmt.setString(6, nic);

            isSuccess = stmt.executeUpdate() > 0;

        } catch (Exception e) {
            System.out.println("Error during supplier registration: " + e.getMessage());
        }

        return isSuccess;
    }

    // Admin Registers any role
    public static boolean insertStaff(String username, String gmail, String password, String phone, String nic, String role) {
        isSuccess = false;

        if (!isNicUnique(nic)) return false;

        try {
            con = DBconnection.getConnection();
            String sql = "INSERT INTO user (username, gmail, password, phone, role, nic) VALUES (?, ?, ?, ?, ?, ?)";
            stmt = con.prepareStatement(sql);
            stmt.setString(1, username);
            stmt.setString(2, gmail);
            stmt.setString(3, password);
            stmt.setString(4, phone);
            stmt.setString(5, role); // Admin-specified role
            stmt.setString(6, nic);

            isSuccess = stmt.executeUpdate() > 0;

        } catch (Exception e) {
            System.out.println("Error inserting staff: " + e.getMessage());
        }

        return isSuccess;
    }

    // Login
    public static List<UserModel> loginValidate(String gmail, String password) {
        List<UserModel> userList = new ArrayList<>();

        try {
            con = DBconnection.getConnection();
            String sql = "SELECT * FROM user WHERE gmail = ? AND password = ?";
            stmt = con.prepareStatement(sql);
            stmt.setString(1, gmail);
            stmt.setString(2, password);
            rs = stmt.executeQuery();

            if (rs.next()) {
                int id = rs.getInt("id");
                String username = rs.getString("username");
                String email = rs.getString("gmail");
                String pass = rs.getString("password");
                String phone = rs.getString("phone");
                String role = rs.getString("role");
                String nic = rs.getString("nic");

                System.out.println("Login success → Role: " + role);

                UserModel user = new UserModel(id, username, email, pass, phone, role, nic);
                userList.add(user);
            } else {
                System.out.println("Login failed for email: " + gmail);
            }

        } catch (Exception e) {
            System.out.println("Login error: " + e.getMessage());
        }

        return userList;
    }

    // Get User by ID
    public static List<UserModel> userProfile(String idStr) {
        int id = Integer.parseInt(idStr);
        List<UserModel> userList = new ArrayList<>();

        try {
            con = DBconnection.getConnection();
            String sql = "SELECT * FROM user WHERE id = ?";
            stmt = con.prepareStatement(sql);
            stmt.setInt(1, id);
            rs = stmt.executeQuery();

            if (rs.next()) {
                UserModel user = new UserModel(
                        rs.getInt("id"),
                        rs.getString("username"),
                        rs.getString("gmail"),
                        rs.getString("password"),
                        rs.getString("phone"),
                        rs.getString("role"),
                        rs.getString("nic")
                );
                userList.add(user);
            }

        } catch (Exception e) {
            System.out.println("Profile fetch error: " + e.getMessage());
        }

        return userList;
    }

    // Admin: Get All Users
    public static List<UserModel> getAllUsers() {
        List<UserModel> users = new ArrayList<>();

        try {
            con = DBconnection.getConnection();
            String sql = "SELECT * FROM user";
            stmt = con.prepareStatement(sql);
            rs = stmt.executeQuery();

            while (rs.next()) {
                UserModel user = new UserModel(
                        rs.getInt("id"),
                        rs.getString("username"),
                        rs.getString("gmail"),
                        rs.getString("password"),
                        rs.getString("phone"),
                        rs.getString("role"),
                        rs.getString("nic")
                );
                users.add(user);
            }

        } catch (Exception e) {
            System.out.println("Error fetching user list: " + e.getMessage());
        }

        return users;
    }

    // Update user
    public static boolean updateUser(int id, String username, String gmail, String password, String phone, String role, String nic) {
        isSuccess = false;

        try {
            con = DBconnection.getConnection();
            String sql = "UPDATE user SET username = ?, gmail = ?, password = ?, phone = ?, role = ?, nic = ? WHERE id = ?";
            stmt = con.prepareStatement(sql);
            stmt.setString(1, username);
            stmt.setString(2, gmail);
            stmt.setString(3, password);
            stmt.setString(4, phone);
            stmt.setString(5, role);
            stmt.setString(6, nic);
            stmt.setInt(7, id);

            isSuccess = stmt.executeUpdate() > 0;

        } catch (Exception e) {
            System.out.println("User update error: " + e.getMessage());
        }

        return isSuccess;
    }

    // Delete user
    public static boolean deleteUser(int id) {
        isSuccess = false;

        try {
            con = DBconnection.getConnection();
            String sql = "DELETE FROM user WHERE id = ?";
            stmt = con.prepareStatement(sql);
            stmt.setInt(1, id);

            isSuccess = stmt.executeUpdate() > 0;

        } catch (Exception e) {
            System.out.println("User delete error: " + e.getMessage());
        }

        return isSuccess;
    }
}
