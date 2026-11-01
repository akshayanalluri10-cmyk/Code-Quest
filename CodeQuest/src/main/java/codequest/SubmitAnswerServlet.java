
package codequest;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.SQLIntegrityConstraintViolationException;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/submit-answer")
public class SubmitAnswerServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doPost(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        HttpSession session = request.getSession(false);

        if (session == null ||
            !(session.getAttribute("studentId") instanceof Number)) {

            response.sendRedirect(
                request.getContextPath() + "/login.jsp");
            return;
        }

        int studentId =
            ((Number) session.getAttribute("studentId")).intValue();

        String missionIdText = request.getParameter("missionId");
        String selectedAnswer = request.getParameter("answer");

        int missionId;

        try {
            missionId = Integer.parseInt(missionIdText);

            if (missionId <= 0) {
                throw new NumberFormatException();
            }

        } catch (NumberFormatException e) {
            showError(request, response, "Invalid mission ID.");
            return;
        }

        if (selectedAnswer == null ||
            !selectedAnswer.matches("[ABCD]")) {

            showError(request, response,
                "Please select an answer.");
            return;
        }

        String studentSql =
            "SELECT total_xp FROM users WHERE id = ? FOR UPDATE";

        String duplicateSql =
            "SELECT id FROM mission_submissions " +
            "WHERE user_id = ? AND mission_id = ?";

        String missionSql =
            "SELECT correct_answer, xp_reward " +
            "FROM missions WHERE id = ?";

        String insertSql =
            "INSERT INTO mission_submissions " +
            "(user_id, mission_id, selected_answer, is_correct) " +
            "VALUES (?, ?, ?, ?)";

        String updateSql =
            "UPDATE users SET total_xp = ?, player_level = ? " +
            "WHERE id = ?";

        try (Connection con = DataBaseConnection.getConnection()) {

            con.setAutoCommit(false);

            try {
                int currentXp;

                // Lock the student record during submission
                try (PreparedStatement ps =
                        con.prepareStatement(studentSql)) {

                    ps.setInt(1, studentId);

                    try (ResultSet rs = ps.executeQuery()) {

                        if (!rs.next()) {
                            con.rollback();
                            showError(request, response,
                                "Student account not found.");
                            return;
                        }

                        currentXp = rs.getInt("total_xp");
                    }
                }

                // Prevent repeated submissions
                try (PreparedStatement ps =
                        con.prepareStatement(duplicateSql)) {

                    ps.setInt(1, studentId);
                    ps.setInt(2, missionId);

                    try (ResultSet rs = ps.executeQuery()) {

                        if (rs.next()) {
                            con.rollback();
                            showError(request, response,
                                "You have already attempted this mission.");
                            return;
                        }
                    }
                }

                String correctAnswer;
                int xpReward;

                // Read the answer from the database
                try (PreparedStatement ps =
                        con.prepareStatement(missionSql)) {

                    ps.setInt(1, missionId);

                    try (ResultSet rs = ps.executeQuery()) {

                        if (!rs.next()) {
                            con.rollback();
                            showError(request, response,
                                "Mission not found.");
                            return;
                        }

                        correctAnswer =
                            rs.getString("correct_answer");

                        xpReward = rs.getInt("xp_reward");
                    }
                }

                if (correctAnswer == null ||
                    !correctAnswer.trim().matches("[ABCD]") ||
                    xpReward < 0) {

                    throw new SQLException(
                        "Invalid correct answer or XP reward.");
                }

                correctAnswer = correctAnswer.trim();

                boolean isCorrect =
                    selectedAnswer.equals(correctAnswer);

                int earnedXp = isCorrect ? xpReward : 0;

                // Save the attempt
                try (PreparedStatement ps =
                        con.prepareStatement(insertSql)) {

                    ps.setInt(1, studentId);
                    ps.setInt(2, missionId);
                    ps.setString(3, selectedAnswer);
                    ps.setBoolean(4, isCorrect);

                    ps.executeUpdate();
                }

                long updatedXp = (long) currentXp + earnedXp;

                if (updatedXp > Integer.MAX_VALUE) {
                    throw new SQLException("XP limit exceeded.");
                }

                int totalXp = (int) updatedXp;
                int playerLevel = (totalXp / 100) + 1;

                // Award XP for a correct answer
                if (earnedXp > 0) {

                    try (PreparedStatement ps =
                            con.prepareStatement(updateSql)) {

                        ps.setInt(1, totalXp);
                        ps.setInt(2, playerLevel);
                        ps.setInt(3, studentId);

                        if (ps.executeUpdate() != 1) {
                            throw new SQLException(
                                "Unable to update student XP.");
                        }
                    }
                }

                con.commit();

                request.setAttribute("isCorrect", isCorrect);
                request.setAttribute("selectedAnswer", selectedAnswer);
                request.setAttribute("correctAnswer", correctAnswer);
                request.setAttribute("earnedXp", earnedXp);
                request.setAttribute("totalXp", totalXp);
                request.setAttribute("playerLevel", playerLevel);

                request.getRequestDispatcher("/mission-result.jsp")
                       .forward(request, response);

            } catch (SQLIntegrityConstraintViolationException e) {

                con.rollback();

                getServletContext().log(
                    "Duplicate or invalid submission", e);

                showError(request, response,
                    "This mission may already have been attempted.");

            } catch (Exception e) {

                con.rollback();

                getServletContext().log(
                    "Mission submission failed", e);

                showError(request, response,
                    "Unable to submit answer. Check Eclipse Console.");
            }

        } catch (SQLException e) {

            getServletContext().log(
                "Submission database error", e);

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

        request.getRequestDispatcher("/mission-result.jsp")
               .forward(request, response);
    }
}
