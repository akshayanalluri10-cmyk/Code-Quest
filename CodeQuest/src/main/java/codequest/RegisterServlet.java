package codequest;

import java.io.IOException;
import java.nio.charset.StandardCharsets;
import java.security.SecureRandom;
import java.sql.*;
import java.util.Base64;

import javax.crypto.SecretKeyFactory;
import javax.crypto.spec.PBEKeySpec;

import codequest.DataBaseConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.*;

@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    private String hashPassword(String password)
            throws Exception {

        byte[] salt = new byte[16];
        new SecureRandom().nextBytes(salt);

        PBEKeySpec spec = new PBEKeySpec(
            password.toCharArray(), salt, 600000, 256);

        try {
            byte[] hash = SecretKeyFactory
                .getInstance("PBKDF2WithHmacSHA256")
                .generateSecret(spec)
                .getEncoded();

            return "pbkdf2:600000:"
                + Base64.getEncoder().encodeToString(salt)
                + ":"
                + Base64.getEncoder().encodeToString(hash);
        } finally {
            spec.clearPassword();
        }
    }

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String username = request.getParameter("username");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String confirm = request.getParameter("confirmPassword");
        
        if (username == null || email == null ||
            password == null || confirm == null ||
            username.trim().isEmpty() ||
            email.trim().isEmpty() ||
            password.isEmpty() || confirm.isEmpty()) {

            showError(request, response,
                "All fields are required.");
            return;
        }

        username = username.trim();
        email = email.trim();

        if (!password.equals(confirm)) {
            showError(request, response,
                "Passwords do not match.");
            return;
        }

        if (username.length() > 50 ||
            email.length() > 100 ||
            !email.matches("^[^\\s@]+@[^\\s@]+\\.[^\\s@]+$")) {

            showError(request, response,
                "Invalid username or email.");
            return;
        }

        try (Connection con =
                DataBaseConnection.getConnection()) {

            String checkSQL =
                "SELECT id FROM users " +
                "WHERE username=? OR email=?";

            try (PreparedStatement ps =
                    con.prepareStatement(checkSQL)) {

                ps.setString(1, username);
                ps.setString(2, email);

                try (ResultSet rs = ps.executeQuery()) {
                    if (rs.next()) {
                        showError(request, response,
                            "Username or email already exists.");
                        return;
                    }
                }
            }

            String sql = "INSERT INTO users "
                    + "(username, email, password, total_xp, player_level) "
                    + "VALUES (?, ?, ?, 0, 1)";
            try (PreparedStatement ps =
                    con.prepareStatement(sql)) {

                ps.setString(1, username);
                ps.setString(2, email);
                ps.setString(3, hashPassword(password));

                ps.executeUpdate();
            }

            request.setAttribute("success",
                "Registration successful!");

            request.getRequestDispatcher("/register.jsp")
                   .forward(request, response);

        } catch (SQLIntegrityConstraintViolationException e) {

            showError(request, response,
                "Username or email already exists.");

        } catch (Exception e) {

            getServletContext().log(
                "Registration failed", e);

            showError(request, response,
                "Registration failed. Please try again.");
        }
    }

    private void showError(
            HttpServletRequest request,
            HttpServletResponse response,
            String message)
            throws ServletException, IOException {

        request.setAttribute("error", message);

        request.getRequestDispatcher("/register.jsp")
               .forward(request, response);
    }
}