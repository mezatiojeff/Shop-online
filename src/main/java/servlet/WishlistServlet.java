package servlet;

import dao.WishlistDAO;
import model.User;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

/**
 * Handles wishlist actions:
 * POST /wishlist?action=add    -> add product to wishlist
 * POST /wishlist?action=remove -> remove product from wishlist
 * GET  /wishlist               -> show wishlist page
 */
public class WishlistServlet extends HttpServlet {

    private final WishlistDAO wishlistDAO = new WishlistDAO();

    /**
     * GET /wishlist - show the wishlist page
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        User user = (User) request.getSession().getAttribute("user");

        // Must be logged in
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        request.setAttribute("wishlist", wishlistDAO.getWishlist(user.getId()));
        request.getRequestDispatcher("wishlist.jsp").forward(request, response);
    }

    /**
     * POST /wishlist - toggle wishlist (add or remove)
     */
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        User user = (User) request.getSession().getAttribute("user");

        // Must be logged in
        if (user == null) {
            response.sendRedirect(request.getContextPath() + "/login");
            return;
        }

        int    productId = Integer.parseInt(request.getParameter("productId"));
        String action    = request.getParameter("action");

        if ("remove".equals(action)) {
            wishlistDAO.removeFromWishlist(user.getId(), productId);
        } else {
            // Toggle: if already in wishlist remove it, otherwise add it
            if (wishlistDAO.isInWishlist(user.getId(), productId)) {
                wishlistDAO.removeFromWishlist(user.getId(), productId);
            } else {
                wishlistDAO.addToWishlist(user.getId(), productId);
            }
        }

        // Go back to previous page
        String referer = request.getHeader("Referer");
        if (referer != null && !referer.isEmpty()) {
            response.sendRedirect(referer);
        } else {
            response.sendRedirect(request.getContextPath() + "/home");
        }
    }
}
