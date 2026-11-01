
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

@WebServlet("/dashboard")
public class DashBoardServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
            !(session.getAttribute("studentId")
                instanceof Number)) {

            response.sendRedirect(
                request.getContextPath() + "/login.jsp");
            return;
        }

        int studentId =
            ((Number) session.getAttribute("studentId"))
                .intValue();

        String studentSql =
            "SELECT username, total_xp, player_level " +
            "FROM users WHERE id = ?";

        String completedSql =
            "SELECT COUNT(*) AS completed " +
            "FROM mission_submissions " +
            "WHERE user_id = ? AND is_correct = TRUE";

        try (Connection con =
                DataBaseConnection.getConnection()) {

            try (PreparedStatement ps =
                    con.prepareStatement(studentSql)) {

                ps.setInt(1, studentId);

                try (ResultSet rs = ps.executeQuery()) {

                    if (!rs.next()) {

                        session.invalidate();

                        response.sendRedirect(
                            request.getContextPath() + "/login.jsp");
                        return;
                    }

                    request.setAttribute(
                        "username",
                        rs.getString("username"));

                    request.setAttribute(
                        "totalXp",
                        rs.getInt("total_xp"));

                    request.setAttribute(
                        "playerLevel",
                        rs.getInt("player_level"));
                }
            }

            int completedMissions = 0;

            try (PreparedStatement ps =
                    con.prepareStatement(completedSql)) {

                ps.setInt(1, studentId);

                try (ResultSet rs = ps.executeQuery()) {

                    if (rs.next()) {
                        completedMissions =
                            rs.getInt("completed");
                    }
                }
            }

            request.setAttribute(
                "completedMissions", completedMissions);

            int totalXp =
                (Integer) request.getAttribute("totalXp");

            int playerLevel =
                (Integer) request.getAttribute("playerLevel");

            int xpPerLevel = 100;

            int levelStartXp =
                Math.max(0, playerLevel - 1) * xpPerLevel;

            int xpIntoLevel =
                Math.max(0, totalXp - levelStartXp);

            int progressXp =
                Math.min(xpIntoLevel, xpPerLevel);

            int remainingXp =
                xpPerLevel - progressXp;

            int progressPercent =
                (progressXp * 100) / xpPerLevel;

            request.setAttribute("progressXp", progressXp);
            request.setAttribute("remainingXp", remainingXp);
            request.setAttribute("progressPercent", progressPercent);
            request.setAttribute("nextLevel", playerLevel + 1);

        } catch (SQLException e) {

            getServletContext().log(
                "Error loading dashboard", e);

            request.setAttribute(
                "error",
                "Unable to load dashboard. Please try again.");
        }

        request.getRequestDispatcher("/dashboard.jsp")
               .forward(request, response);
    }
}
