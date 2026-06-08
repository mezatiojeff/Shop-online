package servlet;

import dao.ProductDAO;
import model.CartItem;
import model.Product;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;

/**
 * Handles all cart operations:
 * GET  /cart         -> show cart page
 * POST /cart         -> add item to cart
 * POST /cart?remove  -> remove item from cart
 * POST /cart?update  -> update item quantity
 */
public class CartServlet extends HttpServlet {

    private final ProductDAO productDAO = new ProductDAO();

    /**
     * GET /cart - display the cart page
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Calculate cart total and count
        List<CartItem> cart  = getCart(request);
        double total         = cart.stream().mapToDouble(CartItem::getSubtotal).sum();
        int    count         = cart.stream().mapToInt(CartItem::getQuantity).sum();

        request.setAttribute("cart",  cart);
        request.setAttribute("total", total);
        request.setAttribute("count", count);

        request.getRequestDispatcher("cart.jsp").forward(request, response);
    }

    /**
     * POST /cart - handles add, remove, update actions
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("remove".equals(action)) {
            int productId = Integer.parseInt(request.getParameter("productId"));
            removeFromCart(request, productId);
            // After remove, stay on cart page
            response.sendRedirect(request.getContextPath() + "/cart");

        } else if ("update".equals(action)) {
            int productId = Integer.parseInt(request.getParameter("productId"));
            int quantity  = Integer.parseInt(request.getParameter("quantity"));
            updateCart(request, productId, quantity);
            // After update, stay on cart page
            response.sendRedirect(request.getContextPath() + "/cart");

        } else {
            // Add to cart - redirect back to previous page
            int productId = Integer.parseInt(request.getParameter("productId"));
            int quantity  = Integer.parseInt(request.getParameter("quantity"));
            addToCart(request, productId, quantity);

            // Get the page the user came from
            String referer = request.getHeader("Referer");
            if (referer != null && !referer.isEmpty()) {
                // Go back to previous page (home or product detail)
                response.sendRedirect(referer);
            } else {
                // Fallback to home
                response.sendRedirect(request.getContextPath() + "/home");
            }
        }
    }
    /**
     * Adds a product to the cart session.
     * If product already in cart, increases quantity.
     */
    private void addToCart(HttpServletRequest request, int productId, int quantity) {
        List<CartItem> cart    = getCart(request);
        Product        product = productDAO.getProductById(productId);

        if (product == null) return;

        // Check if product already in cart
        for (CartItem item : cart) {
            if (item.getProduct().getId() == productId) {
                item.setQuantity(item.getQuantity() + quantity);
                updateCartCount(request, cart);
                return;
            }
        }

        // Product not in cart yet - add new item
        cart.add(new CartItem(product, quantity));
        updateCartCount(request, cart);
    }

    /**
     * Removes a product from the cart session.
     */
    private void removeFromCart(HttpServletRequest request, int productId) {
        List<CartItem> cart = getCart(request);
        cart.removeIf(item -> item.getProduct().getId() == productId);
        updateCartCount(request, cart);
    }

    /**
     * Updates the quantity of a product in the cart.
     */
    private void updateCart(HttpServletRequest request, int productId, int quantity) {
        List<CartItem> cart = getCart(request);

        if (quantity <= 0) {
            removeFromCart(request, productId);
            return;
        }

        for (CartItem item : cart) {
            if (item.getProduct().getId() == productId) {
                item.setQuantity(quantity);
                break;
            }
        }

        updateCartCount(request, cart);
    }

    /**
     * Gets the cart from the session, creates it if it doesn't exist.
     */
    @SuppressWarnings("unchecked")
    private List<CartItem> getCart(HttpServletRequest request) {
        HttpSession    session = request.getSession();
        List<CartItem> cart    = (List<CartItem>) session.getAttribute("cart");

        if (cart == null) {
            cart = new ArrayList<>();
            session.setAttribute("cart", cart);
        }

        return cart;
    }

    /**
     * Updates the cart item count in session (used by navbar badge).
     */
    private void updateCartCount(HttpServletRequest request, List<CartItem> cart) {
        int count = cart.stream().mapToInt(CartItem::getQuantity).sum();
        request.getSession().setAttribute("cartCount", count);
    }
}
