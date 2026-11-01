
package codequest;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/leaderboard")
public class LeaderboardServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        // Only logged-in students can view leaderboard
        if (session == null ||
            !(session.getAttribute("studentId") instanceof Number)) {

            response.sendRedirect(
                request.getContextPath() + "/login.jsp");
            return;
        }

        int studentId =
            ((Number) session.getAttribute("studentId")).intValue();

        List<Map<String, Object>> leaderboard =
            new ArrayList<>();

        String sql =
            "SELECT u.id, u.username, u.total_xp, " +
            "u.player_level, " +
            "COUNT(DISTINCT CASE WHEN s.is_correct = TRUE " +
            "THEN s.mission_id END) AS completed_missions " +
            "FROM users u " +
            "LEFT JOIN mission_submissions s " +
            "ON u.id = s.user_id " +
            "GROUP BY u.id, u.username, " +
            "u.total_xp, u.player_level " +
            "ORDER BY u.total_xp DESC, " +
            "completed_missions DESC, u.id ASC";

        try (Connection con =
                DataBaseConnection.getConnection();

             PreparedStatement ps =
                con.prepareStatement(sql);

             ResultSet rs = ps.executeQuery()) {

            int rank = 1;

            while (rs.next()) {

                Map<String, Object> player =
                    new HashMap<>();

                int userId = rs.getInt("id");

                player.put("rank", rank);
                player.put("userId", userId);
                player.put("username",
                    rs.getString("username"));
                player.put("totalXp",
                    rs.getInt("total_xp"));
                player.put("playerLevel",
                    rs.getInt("player_level"));
                player.put("completedMissions",
                    rs.getInt("completed_missions"));

                player.put("currentStudent",
                    userId == studentId);

                leaderboard.add(player);

                rank++;
            }

            request.setAttribute(
                "leaderboard", leaderboard);

        } catch (SQLException e) {

            getServletContext().log(
                "Error loading leaderboard", e);

            request.setAttribute(
                "error",
                "Unable to load leaderboard. Please try again.");
        }

        request.getRequestDispatcher("/leaderboard.jsp")
               .forward(request, response);
    }
}
