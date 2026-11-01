
<%@ page contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>

<%!
    private String escapeHtml(Object value) {

        if (value == null) return "";

        return value.toString()
            .replace("&", "&amp;")
            .replace("<", "&lt;")
            .replace(">", "&gt;")
            .replace("\"", "&quot;")
            .replace("'", "&#39;");
    }
%>

<%
    jakarta.servlet.http.HttpSession studentSession =
        request.getSession(false);

    if (studentSession == null ||
        studentSession.getAttribute("studentId") == null) {

        response.sendRedirect(
            request.getContextPath() + "/login.jsp");
        return;
    }

    String error =
        (String) request.getAttribute("error");

    Boolean isCorrect =
        (Boolean) request.getAttribute("isCorrect");

    String selectedAnswer =
        (String) request.getAttribute("selectedAnswer");

    String correctAnswer =
        (String) request.getAttribute("correctAnswer");

    Integer earnedXp =
        (Integer) request.getAttribute("earnedXp");

    Integer totalXp =
        (Integer) request.getAttribute("totalXp");

    Integer playerLevel =
        (Integer) request.getAttribute("playerLevel");

    if (error == null && isCorrect == null) {

        response.sendRedirect(
            request.getContextPath() + "/missions");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Mission Result - CodeQuest</title>

    <link rel="stylesheet"
          href="<%= request.getContextPath() %>/style.css">

    <style>
        .result-container {
            max-width: 850px;
            margin: 90px auto;
            padding: 20px;
        }

        .result-card {
            background: #1b253d;
            border: 1px solid #34415f;
            border-radius: 12px;
            padding: 40px;
            text-align: center;
        }

        .result-card h1 {
            margin-bottom: 20px;
        }

        .result-card p {
            margin: 15px 0;
        }

        .result-success {
            color: #22c55e;
        }

        .result-failure {
            color: #ef4444;
        }

        .result-xp {
            color: #00c9e8;
            font-size: 26px;
            margin: 25px 0;
        }

        .result-stats {
            display: flex;
            justify-content: center;
            gap: 20px;
            flex-wrap: wrap;
            margin-top: 25px;
        }

        .result-stat {
            background: #10182b;
            border: 1px solid #34415f;
            border-radius: 8px;
            padding: 20px;
            min-width: 160px;
        }

        .result-actions {
            display: flex;
            justify-content: center;
            gap: 15px;
            flex-wrap: wrap;
            margin-top: 35px;
        }

        .result-button {
            display: inline-block;
            background: #00c9e8;
            color: #06101f;
            padding: 12px 22px;
            border-radius: 7px;
            font-weight: bold;
            text-decoration: none;
        }

        .result-error {
            background: #481e2b;
            color: #ffb4b4;
            padding: 15px;
            border-radius: 7px;
        }
    </style>
</head>

<body>

<header>
    <nav class="navbar">

        <h2 class="logo">CodeQuest</h2>

        <ul class="nav-links">

            <li>
                <a href="<%= request.getContextPath() %>/dashboard">
                    Dashboard
                </a>
            </li>

            <li>
                <a href="<%= request.getContextPath() %>/missions">
                    Missions
                </a>
            </li>

        </ul>

    </nav>
</header>

<main class="result-container">

    <div class="result-card">

        <% if (error != null) { %>

            <h1>Submission Error</h1>

            <p class="result-error">
                <%= escapeHtml(error) %>
            </p>

        <% } else if (Boolean.TRUE.equals(isCorrect)) { %>

            <h1 class="result-success">
                Correct Answer!
            </h1>

            <p>
                Congratulations! You successfully
                completed this programming mission.
            </p>

            <h2 class="result-xp">
                +<%= earnedXp %> XP Earned
            </h2>

            <p>
                Your Answer:
                <strong>
                    <%= escapeHtml(selectedAnswer) %>
                </strong>
            </p>

        <% } else { %>

            <h1 class="result-failure">
                Incorrect Answer
            </h1>

            <p>
                Your submitted answer was incorrect.
            </p>

            <p>
                Your Answer:
                <strong>
                    <%= escapeHtml(selectedAnswer) %>
                </strong>
            </p>

            <p>
                Correct Answer:
                <strong>
                    <%= escapeHtml(correctAnswer) %>
                </strong>
            </p>

            <h2 class="result-xp">
                0 XP Earned
            </h2>

        <% } %>

        <% if (error == null) { %>

            <div class="result-stats">

                <div class="result-stat">

                    <h3>Total XP</h3>

                    <h2><%= totalXp %></h2>

                </div>

                <div class="result-stat">

                    <h3>Current Level</h3>

                    <h2><%= playerLevel %></h2>

                </div>

            </div>

        <% } %>

        <div class="result-actions">

            <a href="<%= request.getContextPath() %>/missions"
               class="result-button">
                Continue Missions
            </a>

            <a href="<%= request.getContextPath() %>/dashboard"
               class="result-button">
                View Dashboard
            </a>

        </div>

    </div>

</main>

</body>
</html>
