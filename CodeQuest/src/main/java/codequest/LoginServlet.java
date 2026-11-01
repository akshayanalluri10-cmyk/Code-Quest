
package codequest;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        // STEP 1: Get username and password
        String username =
                request.getParameter("username");

        String password =
                request.getParameter("password");

        // STEP 2: Validate input
        if (username == null ||
            password == null ||
            username.isBlank() ||
            password.isBlank()) {

            showError(request, response,
                    "Username and password are required.");
            return;
        }

        username = username.trim();

        // STEP 3: SQL query
        String sql =
                "SELECT id, username, password, " +
                "total_xp, player_level " +
                "FROM users WHERE username = ?";

        try (
            Connection con =
                    DataBaseConnection.getConnection();

            PreparedStatement ps =
                    con.prepareStatement(sql)
        ) {

            ps.setString(1, username);

            try (ResultSet rs = ps.executeQuery()) {

                // STEP 4: Check whether student exists
                if (rs.next()) {

                    System.out.println(
                        "DEBUG: Student found in database"
                    );

                    // STEP 5: Verify entered password
                    String storedHash =
                            rs.getString("password");

                    boolean passwordMatches =
                            Password.verifyPassword(
                                    password,
                                    storedHash
                            );

                    System.out.println(
                        "DEBUG: Password verification = "
                        + passwordMatches
                    );

                    if (passwordMatches) {

                        System.out.println(
                            "DEBUG: Student login successful"
                        );

                        // STEP 6: Invalidate old session
                        HttpSession oldSession =
                                request.getSession(false);

                        if (oldSession != null) {
                            oldSession.invalidate();
                        }

                        // STEP 7: Create new session
                        HttpSession session =
                                request.getSession(true);

                        session.setAttribute(
                                "studentId",
                                rs.getInt("id")
                        );

                        session.setAttribute(
                                "username",
                                rs.getString("username")
                        );

                        session.setMaxInactiveInterval(1800);

                        // STEP 8: Redirect to dashboard
                        response.sendRedirect(
                                request.getContextPath()
                                + "/dashboard"
                        );

                        return;

                    } else {

                        System.out.println(
                            "DEBUG: Password verification failed"
                        );

                        showError(
                                request,
                                response,
                                "Invalid username or password."
                        );

                        return;
                    }

                } else {

                    System.out.println(
                        "DEBUG: Student not found in database"
                    );

                    showError(
                            request,
                            response,
                            "Invalid username or password."
                    );

                    return;
                }
            }

        } catch (SQLException e) {

            getServletContext().log(
                    "Student login database error", e
            );

            showError(
                    request,
                    response,
                    "Database error. Please try again."
            );
        }
    }

    // Display error on login.jsp
    private void showError(
            HttpServletRequest request,
            HttpServletResponse response,
            String message)
            throws ServletException, IOException {

        request.setAttribute("error", message);

        request.getRequestDispatcher("/login.jsp")
               .forward(request, response);
    }
}
