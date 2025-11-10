package model;

public class Book {
    private int id;
    private String title;
    private String author;
    private double price;
    private String image;
    private int quantity;
    private int categoryId; // ✅ Đổi từ String -> int và tên cho đúng DB

    // --- Constructor ---
    public Book() {}

    // --- Getter & Setter ---
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }

    public String getAuthor() { return author; }
    public void setAuthor(String author) { this.author = author; }

    public double getPrice() { return price; }
    public void setPrice(double price) { this.price = price; }

    public String getImage() { return image; }
    public void setImage(String image) { this.image = image; }

    public int getQuantity() { return quantity; }
    public void setQuantity(int quantity) { this.quantity = quantity; }

    public int getCategoryId() { return categoryId; } // ✅ Getter
    public void setCategoryId(int categoryId) { this.categoryId = categoryId; } // ✅ Setter
}
