
package codequest;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/admin-login")
public class AdminLoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        // STEP 1: Read admin login details
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        // STEP 2: Validate input
        if (username == null || password == null ||
            username.isBlank() || password.isBlank()) {

            showError(request, response,
                "Admin username and password are required.");
            return;
        }

        username = username.trim();

        // STEP 3: Search the admins table
        String sql =
            "SELECT id, username, password " +
            "FROM admins WHERE username = ?";

        try (Connection con =
                DataBaseConnection.getConnection();

             PreparedStatement ps =
                con.prepareStatement(sql)) {

            ps.setString(1, username);

            try (ResultSet rs = ps.executeQuery()) {

                // STEP 4: Check whether admin exists
                if (!rs.next()) {

                    System.out.println(
                        "DEBUG: Admin account not found"
                    );

                    showError(request, response,
                        "Incorrect admin username or password.");
                    return;
                }

                System.out.println(
                    "DEBUG: Admin account found"
                );

                // STEP 5: Verify admin password
                String storedHash = rs.getString("password");

                boolean passwordMatches =
                    Password.verifyPassword(
                        password, storedHash
                    );

                System.out.println(
                    "DEBUG: Admin password verification = "
                    + passwordMatches
                );

                if (!passwordMatches) {

                    showError(request, response,
                        "Incorrect admin username or password.");
                    return;
                }

                // STEP 6: Create admin session
                HttpSession oldSession =
                    request.getSession(false);

                if (oldSession != null) {
                    oldSession.invalidate();
                }

                HttpSession session =
                    request.getSession(true);

                session.setAttribute(
                    "adminId", rs.getInt("id")
                );

                session.setAttribute(
                    "adminUsername",
                    rs.getString("username")
                );

                session.setMaxInactiveInterval(1800);

                System.out.println(
                    "DEBUG: Admin login successful"
                );

                // STEP 7: Open admin dashboard
                response.sendRedirect(
                    request.getContextPath()
                    + "/admin-dashboard.jsp"
                );

                return;
            }

        } catch (SQLException e) {

            getServletContext().log(
                "Admin login database error", e
            );

            showError(request, response,
                "Database error. Please try again.");
        }
    }

    private void showError(
            HttpServletRequest request,
            HttpServletResponse response,
            String message)
            throws ServletException, IOException {

        request.setAttribute("error", message);

        request.getRequestDispatcher("/admin-login.jsp")
               .forward(request, response);
    }
}
