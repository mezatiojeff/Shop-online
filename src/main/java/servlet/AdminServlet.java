package servlet;

import dao.AdminDAO;
import model.Admin;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

/**
 * Handles all admin panel requests.
 * GET  /admin          -> show dashboard
 * GET  /admin?page=products -> show products
 * GET  /admin?page=users    -> show users
 * POST /admin?action=login  -> authenticate admin
 * POST /admin?action=addProduct    -> add product
 * POST /admin?action=deleteProduct -> delete product
 */
public class AdminServlet extends HttpServlet {

    private final AdminDAO adminDAO = new AdminDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession();
        Admin admin = (Admin) session.getAttribute("admin");

        // Show login page if not authenticated
        if (admin == null) {
            request.getRequestDispatcher("admin-login.jsp").forward(request, response);
            return;
        }

        String page = request.getParameter("page");

        if ("products".equals(page)) {
            // Products management page
            request.setAttribute("products", adminDAO.getAllProducts());
            request.getRequestDispatcher("admin-products.jsp").forward(request, response);

        } else if ("users".equals(page)) {
            // Users management page
            request.setAttribute("users", adminDAO.getAllUsers());
            request.getRequestDispatcher("admin-users.jsp").forward(request, response);

        } else {
            // Dashboard - load stats
            request.setAttribute("countProducts", adminDAO.countProducts());
            request.setAttribute("countOrders",   adminDAO.countOrders());
            request.setAttribute("countUsers",    adminDAO.countUsers());
            request.setAttribute("totalRevenue",  adminDAO.totalRevenue());
            request.getRequestDispatcher("admin-dashboard.jsp").forward(request, response);
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("login".equals(action)) {
            // Admin login
            String username = request.getParameter("username");
            String password = request.getParameter("password");
            Admin admin = adminDAO.login(username, password);

            if (admin != null) {
                request.getSession().setAttribute("admin", admin);
                response.sendRedirect(request.getContextPath() + "/admin");
            } else {
                request.setAttribute("error", "Invalid username or password.");
                request.getRequestDispatcher("admin-login.jsp").forward(request, response);
            }

        } else if ("addProduct".equals(action)) {
            // Add new product
            String name        = request.getParameter("name");
            String description = request.getParameter("description");
            double price       = Double.parseDouble(request.getParameter("price"));
            int    stock       = Integer.parseInt(request.getParameter("stock"));
            String image       = request.getParameter("image");
            String category    = request.getParameter("category");

            adminDAO.addProduct(name, description, price, stock, image, category);
            response.sendRedirect(request.getContextPath() + "/admin?page=products");

        } else if ("deleteProduct".equals(action)) {
            // Delete product
            int id = Integer.parseInt(request.getParameter("id"));
            adminDAO.deleteProduct(id);
            response.sendRedirect(request.getContextPath() + "/admin?page=products");

        } else if ("updateProduct".equals(action)) {
            // Update product
            int    id          = Integer.parseInt(request.getParameter("id"));
            String name        = request.getParameter("name");
            String description = request.getParameter("description");
            double price       = Double.parseDouble(request.getParameter("price"));
            int    stock       = Integer.parseInt(request.getParameter("stock"));
            String image       = request.getParameter("image");
            String category    = request.getParameter("category");

            adminDAO.updateProduct(id, name, description, price, stock, image, category);
            response.sendRedirect(request.getContextPath() + "/admin?page=products");

        } else if ("logout".equals(action)) {
            // Admin logout
            request.getSession().invalidate();
            response.sendRedirect(request.getContextPath() + "/admin");
        }
    }
}