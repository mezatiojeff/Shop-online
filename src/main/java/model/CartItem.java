package model;

/**
 * Represents a single item in the shopping cart.
 * Stored in the user's session.
 */
public class CartItem {

    private Product product;
    private int     quantity;

    public CartItem(Product product, int quantity) {
        this.product  = product;
        this.quantity = quantity;
    }

    // ---- Getters & Setters ----

    public Product getProduct()              { return product; }
    public void    setProduct(Product p)     { this.product = p; }

    public int  getQuantity()                { return quantity; }
    public void setQuantity(int quantity)    { this.quantity = quantity; }

    // Returns the total price for this item (price x quantity)
    public double getSubtotal() {
        return product.getPrice() * quantity;
    }
}
