package StockManagmentPackage;

public class StockModel {
	
	private int id;
	private String name;
	private String category;
	private String quantity;
	private String price;
	private String userId;
	
	
	public StockModel(int id, String name, String category, String quantity, String price, String userId) {
		super();
		this.id = id;
		this.name = name;
		this.category = category;
		this.quantity = quantity;
		this.price = price;
		this.userId = userId;
	}


	public String getUser_id() {
		return userId;
	}


	public void setUser_id(String userId) {
		this.userId = userId;
	}


	public int getId() {
		return id;
	}


	public void setId(int id) {
		this.id = id;
	}


	public String getName() {
		return name;
	}


	public void setName(String name) {
		this.name = name;
	}


	public String getCategory() {
		return category;
	}


	public void setCategory(String category) {
		this.category = category;
	}


	public String getQuantity() {
		return quantity;
	}


	public void setQuantity(String quantity) {
		this.quantity = quantity;
	}


	public String getPrice() {
		return price;
	}


	public void setPrice(String price) {
		this.price = price;
	}
	
	

}
