package servlet;

import dao.UserDAO;
import model.User;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

/**
 * Handles POST /register - creates a new user account and logs them in directly.
 */
public class RegisterServlet extends HttpServlet {

    private final UserDAO userDAO = new UserDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String name     = request.getParameter("name");
        String email    = request.getParameter("email");
        String password = request.getParameter("password");

        // Check if email already exists
        if (userDAO.emailExists(email)) {
            request.setAttribute("error", "This email is already registered.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }

        // Register the new user
        boolean success = userDAO.register(name, email, password);

        if (success) {
            // Automatically log the user in after registration
            User user = userDAO.login(email, password);

            if (user != null) {
                // Store user in session
                HttpSession session = request.getSession();
                session.setAttribute("user", user);
            }

            // Redirect directly to home page
            response.sendRedirect(request.getContextPath() + "/home");

        } else {
            request.setAttribute("error", "Registration failed. Please try again.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }
}