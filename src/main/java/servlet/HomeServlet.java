package servlet;

import dao.ProductDAO;
import model.Product;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

/**
 * Servlet that handles the home page (/).
 * Fetches the product list and forwards it to index.jsp.
 */

public class HomeServlet extends HttpServlet {

    // DAO instance to interact with the products table
    private final ProductDAO productDAO = new ProductDAO();

    /**
     * Handles GET requests on the home page.
     * Supports optional ?category= and ?search= parameters.
     */
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<Product> products;

        // Get optional URL parameters
        String category = request.getParameter("category");
        String search   = request.getParameter("search");

        if (search != null && !search.trim().isEmpty()) {
            // User submitted a search query
            products = productDAO.searchProducts(search.trim());
            request.setAttribute("activeSearch", search.trim());

        } else if (category != null && !category.trim().isEmpty()) {
            // User clicked a category filter
            products = productDAO.getProductsByCategory(category.trim());
            request.setAttribute("activeCategory", category.trim());

        } else {
            // No filter: load all products
            products = productDAO.getAllProducts();
        }

        // Send the product list to the JSP view
        request.setAttribute("products", products);

        // Forward to the view (index.jsp)
        request.getRequestDispatcher("index.jsp").forward(request, response);
    }
}