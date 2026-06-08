package model;

/**
 * Model class representing a product from the 'products' table.
 * Each field matches a column in the database.
 */
public class Product {

    private int    id;
    private String name;
    private String description;
    private double price;
    private int    stock;
    private String image;
    private String category;

    // ---- Constructor ----
    public Product() {}

    public Product(int id, String name, String description,
                   double price, int stock, String image, String category) {
        this.id          = id;
        this.name        = name;
        this.description = description;
        this.price       = price;
        this.stock       = stock;
        this.image       = image;
        this.category    = category;
    }

    // ---- Getters & Setters ----

    public int    getId()                        { return id; }
    public void   setId(int id)                  { this.id = id; }

    public String getName()                      { return name; }
    public void   setName(String name)           { this.name = name; }

    public String getDescription()               { return description; }
    public void   setDescription(String d)       { this.description = d; }

    public double getPrice()                     { return price; }
    public void   setPrice(double price)         { this.price = price; }

    public int    getStock()                     { return stock; }
    public void   setStock(int stock)            { this.stock = stock; }

    public String getImage()                     { return image; }
    public void   setImage(String image)         { this.image = image; }

    public String getCategory()                  { return category; }
    public void   setCategory(String category)   { this.category = category; }
}