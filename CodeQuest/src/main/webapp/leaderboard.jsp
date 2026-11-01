
<%@ page contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>

<%@ page import="java.util.List" %>
<%@ page import="java.util.Map" %>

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
        !(studentSession.getAttribute("studentId")
            instanceof Number)) {

        response.sendRedirect(
            request.getContextPath() + "/login.jsp");
        return;
    }

    String contextPath = request.getContextPath();

    List<Map<String, Object>> leaderboard =
        (List<Map<String, Object>>)
            request.getAttribute("leaderboard");

    String error =
        (String) request.getAttribute("error");

    // Load data through servlet
    if (leaderboard == null && error == null) {

        response.sendRedirect(
            contextPath + "/leaderboard");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Global Leaderboard - CodeQuest</title>

    <link rel="stylesheet"
          href="<%= contextPath %>/style.css">

    <style>
        .leaderboard-section {
            max-width: 1100px;
            margin: 60px auto;
            padding: 20px;
        }

        .leaderboard-heading {
            text-align: center;
            margin-bottom: 35px;
        }

        .leaderboard-heading h1 {
            font-size: 36px;
            color: #00c9e8;
            margin-bottom: 12px;
        }

        .leaderboard-heading p {
            color: #aebbd2;
        }

        .leaderboard-card {
            background: #1b253d;
            border: 1px solid #35415e;
            border-radius: 12px;
            padding: 25px;
            overflow-x: auto;
        }

        .leaderboard-table {
            width: 100%;
            border-collapse: collapse;
            text-align: center;
        }

        .leaderboard-table th {
            background: #10182b;
            color: #00c9e8;
            padding: 17px;
            font-size: 15px;
            border-bottom: 1px solid #35415e;
        }

        .leaderboard-table td {
            padding: 17px;
            color: #f5f7ff;
            border-bottom: 1px solid #35415e;
        }

        .leaderboard-table tr:hover {
            background: #26344f;
        }

        .first-place {
            color: #ffd700;
            font-weight: bold;
        }

        .second-place {
            color: #c0c0c0;
            font-weight: bold;
        }

        .third-place {
            color: #cd7f32;
            font-weight: bold;
        }

        .current-student {
            background: #143c50;
        }

        .you-label {
            color: #00c9e8;
            font-size: 12px;
            font-weight: bold;
            margin-left: 6px;
        }

        .xp-value {
            color: #00c9e8;
            font-weight: bold;
        }

        .leaderboard-error {
            background: #481e2b;
            color: #ffb4b4;
            padding: 18px;
            border-radius: 8px;
            text-align: center;
        }

        .leaderboard-empty {
            padding: 35px;
            text-align: center;
            color: #aebbd2;
        }

        .leaderboard-actions {
            text-align: center;
            margin-top: 30px;
        }

        .leaderboard-button {
            display: inline-block;
            background: #00c9e8;
            color: #06101f;
            padding: 13px 25px;
            border-radius: 7px;
            font-weight: bold;
            text-decoration: none;
            margin: 6px;
        }
    </style>

</head>

<body>

<header>

    <nav class="navbar">

        <h2 class="logo">CodeQuest</h2>

        <ul class="nav-links">

            <li>
                <a href="<%= contextPath %>/index.html">
                    Home
                </a>
            </li>

            <li>
                <a href="<%= contextPath %>/dashboard">
                    Dashboard
                </a>
            </li>

            <li>
                <a href="<%= contextPath %>/missions">
                    Missions
                </a>
            </li>

            <li>
                <a href="<%= contextPath %>/leaderboard">
                    Leaderboard
                </a>
            </li>

        </ul>

    </nav>

</header>

<main class="leaderboard-section">

    <div class="leaderboard-heading">

        <h1>Global Leaderboard</h1>

        <p>
            Compete with other students and climb
            the CodeQuest rankings.
        </p>

    </div>

    <div class="leaderboard-card">

        <% if (error != null) { %>

            <div class="leaderboard-error">
                <%= escapeHtml(error) %>
            </div>

        <% } else if (leaderboard.isEmpty()) { %>

            <div class="leaderboard-empty">
                No students are available on the leaderboard.
            </div>

        <% } else { %>

            <table class="leaderboard-table">

                <thead>
                    <tr>
                        <th>Rank</th>
                        <th>Username</th>
                        <th>Total XP</th>
                        <th>Level</th>
                        <th>Completed Missions</th>
                    </tr>
                </thead>

                <tbody>

                <% for (Map<String, Object> player : leaderboard) {

                    int rank =
                        ((Number) player.get("rank")).intValue();

                    boolean currentStudent =
                        Boolean.TRUE.equals(
                            player.get("currentStudent"));

                    String rankClass = "";

                    if (rank == 1) {
                        rankClass = "first-place";
                    } else if (rank == 2) {
                        rankClass = "second-place";
                    } else if (rank == 3) {
                        rankClass = "third-place";
                    }
                %>

                    <tr class="<%= currentStudent
                        ? "current-student" : "" %>">

                        <td class="<%= rankClass %>">

                            <% if (rank == 1) { %>
                                &#129351;
                            <% } else if (rank == 2) { %>
                                &#129352;
                            <% } else if (rank == 3) { %>
                                &#129353;
                            <% } else { %>
                                <%= rank %>
                            <% } %>

                        </td>

                        <td>
                            <%= escapeHtml(
                                player.get("username")) %>

                            <% if (currentStudent) { %>
                                <span class="you-label">
                                    (You)
                                </span>
                            <% } %>
                        </td>

                        <td class="xp-value">
                            <%= player.get("totalXp") %> XP
                        </td>

                        <td>
                            <%= player.get("playerLevel") %>
                        </td>

                        <td>
                            <%= player.get("completedMissions") %>
                        </td>

                    </tr>

                <% } %>

                </tbody>

            </table>

        <% } %>

    </div>

    <div class="leaderboard-actions">

        <a href="<%= contextPath %>/dashboard"
           class="leaderboard-button">
            Back to Dashboard
        </a>

        <a href="<%= contextPath %>/missions"
           class="leaderboard-button">
            Play More Missions
        </a>

    </div>

</main>

</body>

</html>
