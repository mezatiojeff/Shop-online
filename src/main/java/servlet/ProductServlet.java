package servlet;

import dao.ProductDAO;
import dao.WishlistDAO;
import model.Product;
import model.User;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * Handles GET /product?id=X - shows the detail page of a product.
 */
public class ProductServlet extends HttpServlet {

    private final ProductDAO  productDAO  = new ProductDAO();
    private final WishlistDAO wishlistDAO = new WishlistDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String idParam = request.getParameter("id");

        if (idParam == null || idParam.trim().isEmpty()) {
            response.sendRedirect(request.getContextPath() + "/home");
            return;
        }

        try {
            int     id      = Integer.parseInt(idParam);
            Product product = productDAO.getProductById(id);

            if (product == null) {
                response.sendRedirect(request.getContextPath() + "/home");
                return;
            }

            // Send product to JSP
            request.setAttribute("product", product);

            // Check if product is in user's wishlist
            User user = (User) request.getSession().getAttribute("user");
            if (user != null) {
                boolean inWishlist = wishlistDAO.isInWishlist(user.getId(), id);
                request.setAttribute("inWishlist", inWishlist);
            } else {
                request.setAttribute("inWishlist", false);
            }

            request.getRequestDispatcher("product.jsp").forward(request, response);

        } catch (NumberFormatException e) {
            response.sendRedirect(request.getContextPath() + "/home");
        }
    }
}