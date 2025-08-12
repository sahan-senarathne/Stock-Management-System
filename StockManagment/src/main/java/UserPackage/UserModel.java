package UserPackage;

import java.io.Serializable;

public class UserModel implements Serializable {
    private static final long serialVersionUID = 1L;
	private int id;
	private String username;
	private String gmail;
	private String password;
	private String phone;
	private String role;
	private String nic;
	
	public UserModel(int id, String username, String gmail, String password, String phone, String role, String nic) {
		super();
		this.id = id;
		this.username = username;
		this.gmail = gmail;
		this.password = password;
		this.phone = phone;
		this.role = role;
		this.nic = nic;
	}

	public String getNic() {
		return nic;
	}

	public void setNic(String nic) {
		this.nic = nic;
	}

	public String getRole() {
		return role;
	}

	public void setRole(String role) {
		this.role = role;
	}

	public int getId() {
		return id;
	}

	public void setId(int id) {
		this.id = id;
	}

	public String getUsername() {
		return username;
	}

	public void setUsername(String username) {
		this.username = username;
	}

	public String getGmail() {
		return gmail;
	}

	public void setGmail(String gmail) {
		this.gmail = gmail;
	}

	public String getPassword() {
		return password;
	}

	public void setPassword(String password) {
		this.password = password;
	}

	public String getPhone() {
		return phone;
	}

	public void setPhone(String phone) {
		this.phone = phone;
	}
	
	
	

}
