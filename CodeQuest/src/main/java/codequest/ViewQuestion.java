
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
import java.util.ArrayList;
import java.util.List;
import java.util.Map;

@WebServlet("/view-questions")
public class ViewQuestion extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(
            HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);

        if (session == null ||
            session.getAttribute("adminId") == null) {

            response.sendRedirect(
                request.getContextPath() + "/admin-login.jsp"
            );
            return;
        }

        List<Map<String, Object>> questions =
                new ArrayList<>();

        String sql =
            "SELECT id, title, category, difficulty, xp_reward " +
            "FROM missions ORDER BY id DESC";

        try (Connection con = DataBaseConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {

                Map<String, Object> question = Map.of(
                    "id", rs.getInt("id"),
                    "title", rs.getString("title"),
                    "category", rs.getString("category"),
                    "difficulty", rs.getString("difficulty"),
                    "xp_reward", rs.getInt("xp_reward")
                );

                questions.add(question);
            }

        } catch (SQLException e) {

            getServletContext().log(
                "Error retrieving questions", e
            );

            request.setAttribute(
                "error",
                "Unable to load questions. Please try again."
            );
        }

        request.setAttribute("questions", questions);

        request.getRequestDispatcher("/view-questions.jsp")
               .forward(request, response);
    }
}
