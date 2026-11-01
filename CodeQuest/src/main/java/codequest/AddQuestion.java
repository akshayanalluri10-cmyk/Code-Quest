
package codequest;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/add-question")
public class AddQuestion extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        if (!isAdminLoggedIn(request)) {
            response.sendRedirect(
                request.getContextPath() + "/admin-login.jsp"
            );
            return;
        }

        request.getRequestDispatcher("/add-question.jsp")
               .forward(request, response);
    }

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        if (!isAdminLoggedIn(request)) {
            response.sendRedirect(
                request.getContextPath() + "/admin-login.jsp"
            );
            return;
        }

        request.setCharacterEncoding("UTF-8");

        String title = trim(request.getParameter("title"));
        String description = trim(request.getParameter("description"));
        String category = trim(request.getParameter("category"));
        String difficulty = trim(request.getParameter("difficulty"));

        String optionA = trim(request.getParameter("option_a"));
        String optionB = trim(request.getParameter("option_b"));
        String optionC = trim(request.getParameter("option_c"));
        String optionD = trim(request.getParameter("option_d"));

        String correctAnswer =
            trim(request.getParameter("correct_answer"));

        String xpValue =
            trim(request.getParameter("xp_reward"));

        // Validate required fields
        if (title.isEmpty() ||
            description.isEmpty() ||
            optionA.isEmpty() ||
            optionB.isEmpty() ||
            optionC.isEmpty() ||
            optionD.isEmpty() ||
            xpValue.isEmpty()) {

            showError(request, response,
                "Please fill in all required fields.");
            return;
        }

        // Validate database column lengths
        if (title.length() > 200 ||
            optionA.length() > 500 ||
            optionB.length() > 500 ||
            optionC.length() > 500 ||
            optionD.length() > 500) {

            showError(request, response,
                "Title or answer choice exceeds the allowed length.");
            return;
        }

        // Validate category
        if (!category.equals("Java") &&
            !category.equals("SQL") &&
            !category.equals("DSA")) {

            showError(request, response,
                "Please select a valid category.");
            return;
        }

        // Validate difficulty
        if (!difficulty.equals("Easy") &&
            !difficulty.equals("Medium") &&
            !difficulty.equals("Hard")) {

            showError(request, response,
                "Please select a valid difficulty.");
            return;
        }

        // Validate correct answer
        if (!correctAnswer.equals("A") &&
            !correctAnswer.equals("B") &&
            !correctAnswer.equals("C") &&
            !correctAnswer.equals("D")) {

            showError(request, response,
                "Please select the correct answer.");
            return;
        }

        int xpReward;

        try {
            xpReward = Integer.parseInt(xpValue);

            if (xpReward <= 0 || xpReward > 1000) {
                showError(request, response,
                    "XP reward must be between 1 and 1000.");
                return;
            }

        } catch (NumberFormatException e) {
            showError(request, response,
                "Please enter a valid XP reward.");
            return;
        }

        String sql =
            "INSERT INTO missions " +
            "(title, description, category, difficulty, " +
            "option_a, option_b, option_c, option_d, " +
            "correct_answer, xp_reward) " +
            "VALUES (?, ?, ?, ?, ?, ?, ?, ?, ?, ?)";

        try (
            Connection con =
                DataBaseConnection.getConnection();

            PreparedStatement ps =
                con.prepareStatement(sql)
        ) {

            ps.setString(1, title);
            ps.setString(2, description);
            ps.setString(3, category);
            ps.setString(4, difficulty);

            ps.setString(5, optionA);
            ps.setString(6, optionB);
            ps.setString(7, optionC);
            ps.setString(8, optionD);

            ps.setString(9, correctAnswer);
            ps.setInt(10, xpReward);

            int rows = ps.executeUpdate();

            if (rows > 0) {

                // Redirect to prevent duplicate insertion
                // when the browser refreshes the page.
                HttpSession session = request.getSession(false);
                session.setAttribute(
                    "questionSuccess",
                    "Question added successfully!"
                );

                response.sendRedirect(
                    request.getContextPath() + "/add-question"
                );

            } else {
                showError(request, response,
                    "Unable to save the question.");
            }

        } catch (SQLException e) {

            // Keep detailed database errors in server logs.
            getServletContext().log(
                "Error inserting mission", e
            );

            showError(request, response,
                "Database error. Please check the server logs.");
        }
    }

    private boolean isAdminLoggedIn(
            HttpServletRequest request) {

        HttpSession session =
            request.getSession(false);

        return session != null &&
               session.getAttribute("adminId") != null;
    }

    private String trim(String value) {
        return value == null ? "" : value.trim();
    }

    private void showError(
            HttpServletRequest request,
            HttpServletResponse response,
            String message)
            throws ServletException, IOException {

        request.setAttribute("error", message);

        request.getRequestDispatcher("/add-question.jsp")
               .forward(request, response);
    }
}
