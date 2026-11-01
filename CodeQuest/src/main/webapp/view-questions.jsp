
<%@ page contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>

<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>

<%!
    private String escapeHtml(Object value) {
        if (value == null) return "";

        return String.valueOf(value)
            .replace("&", "&amp;")
            .replace("<", "&lt;")
            .replace(">", "&gt;")
            .replace("\"", "&quot;")
            .replace("'", "&#39;");
    }
%>

<%
    jakarta.servlet.http.HttpSession adminSession =
        request.getSession(false);

    if (adminSession == null ||
        adminSession.getAttribute("adminId") == null) {

        response.sendRedirect(
            request.getContextPath() + "/admin-login.jsp"
        );
        return;
    }

    // Questions must come from ViewQuestionsServlet
    if (request.getAttribute("questions") == null) {
        response.sendRedirect(
            request.getContextPath() + "/view-questions"
        );
        return;
    }

    List<Map<String, Object>> questions =
        (List<Map<String, Object>>)
        request.getAttribute("questions");

    String error = (String) request.getAttribute("error");
%>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Manage Questions - CodeQuest</title>

    <link rel="stylesheet"
          href="<%= request.getContextPath() %>/style.css">
</head>

<body>

<header>
    <nav class="navbar">

        <h2 class="logo">CodeQuest Admin</h2>

        <ul class="nav-links">

            <li>
                <a href="<%= request.getContextPath() %>/admin-dashboard.jsp">
                    Dashboard
                </a>
            </li>

            <li>
                <a href="<%= request.getContextPath() %>/add-question">
                    Add Question
                </a>
            </li>

            <li>
                <form action="<%= request.getContextPath() %>/admin-logout"
                      method="post">

                    <button type="submit" class="logout-btn">
                        Logout
                    </button>

                </form>
            </li>

        </ul>
    </nav>
</header>

<main class="dashboard-section">

    <div class="dashboard-container">

        <h1>Question Management</h1>

        <p>View all programming missions created by the administrator.</p>

        <a href="<%= request.getContextPath() %>/add-question"
           class="register-btn">
            + Add New Question
        </a>

        <% if (error != null) { %>
            <p class="error-message">
                <%= escapeHtml(error) %>
            </p>
        <% } %>

        <div class="questions-table-wrapper">

            <table class="questions-table">

                <thead>
                    <tr>
                        <th>ID</th>
                        <th>Question Title</th>
                        <th>Category</th>
                        <th>Difficulty</th>
                        <th>XP Reward</th>
                    </tr>
                </thead>

                <tbody>

                <% if (questions.isEmpty()) { %>

                    <tr>
                        <td colspan="5" class="empty-message">
                            No questions available yet.
                        </td>
                    </tr>

                <% } else {

                    for (Map<String, Object> question : questions) {
                %>

                    <tr>

                        <td>
                            <%= question.get("id") %>
                        </td>

                        <td>
                            <%= escapeHtml(question.get("title")) %>
                        </td>

                        <td>
                            <%= escapeHtml(question.get("category")) %>
                        </td>

                        <td>
                            <%= escapeHtml(question.get("difficulty")) %>
                        </td>

                        <td>
                            <%= question.get("xp_reward") %> XP
                        </td>

                    </tr>

                <%  }
                   }
                %>

                </tbody>
            </table>

        </div>

    </div>

</main>

</body>
</html>
