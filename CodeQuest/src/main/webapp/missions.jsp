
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

    List<Map<String, Object>> missions =
        (List<Map<String, Object>>)
            request.getAttribute("missions");

    String error =
        (String) request.getAttribute("error");

    if (missions == null && error == null) {

        response.sendRedirect(contextPath + "/missions");
        return;
    }
%>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Programming Missions - CodeQuest</title>

    <link rel="stylesheet"
          href="<%= contextPath %>/style.css">

    <style>
        .mission-container {
            max-width: 1050px;
            margin: 50px auto;
            padding: 20px;
        }

        .mission-card {
            background: #1b253d;
            border: 1px solid #35415e;
            border-radius: 12px;
            padding: 30px;
            margin-bottom: 25px;
        }

        .mission-card h2 {
            margin-bottom: 12px;
        }

        .mission-details {
            color: #00c9e8;
            margin-bottom: 18px;
        }

        .mission-description {
            margin-bottom: 20px;
            line-height: 1.7;
            white-space: pre-wrap;
        }

        .answer-option {
            display: block;
            padding: 14px;
            margin: 10px 0;
            background: #10182b;
            border: 1px solid #35415e;
            border-radius: 7px;
            cursor: pointer;
        }

        .answer-option input {
            margin-right: 10px;
        }

        .submit-answer-btn {
            background: #00c9e8;
            color: #06101f;
            border: none;
            border-radius: 7px;
            padding: 13px 25px;
            margin-top: 18px;
            font-weight: bold;
            cursor: pointer;
        }

        .mission-message {
            padding: 18px;
            background: #1b253d;
            border-radius: 8px;
            margin-top: 20px;
        }
    </style>
</head>

<body>

<header>
    <nav class="navbar">

        <h2 class="logo">CodeQuest</h2>

        <ul class="nav-links">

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
                <a href="<%= contextPath %>/leaderboard.jsp">
                    Leaderboard
                </a>
            </li>

        </ul>

    </nav>
</header>

<main class="mission-container">

    <h1>Programming Missions</h1>

    <p>
        Answer programming questions and earn XP.
    </p>

    <% if (error != null) { %>

        <div class="mission-message">
            <%= escapeHtml(error) %>
        </div>

    <% } else if (missions.isEmpty()) { %>

        <div class="mission-message">
            No missions are available right now.
        </div>

    <% } else { %>

        <% for (Map<String, Object> mission : missions) {

            Object missionId = mission.get("id");
            Object title = mission.get("title");
            Object description = mission.get("description");
            Object category = mission.get("category");
            Object difficulty = mission.get("difficulty");
            Object xpReward = mission.get("xp_reward");

            Object optionA = mission.get("option_a");
            Object optionB = mission.get("option_b");
            Object optionC = mission.get("option_c");
            Object optionD = mission.get("option_d");
        %>

        <div class="mission-card">

            <h2>
                <%= escapeHtml(title) %>
            </h2>

            <p class="mission-details">

                Category:
                <%= escapeHtml(category) %>

                |

                Difficulty:
                <%= escapeHtml(difficulty) %>

                |

                XP:
                <%= escapeHtml(xpReward) %>

            </p>

            <p class="mission-description"><%= escapeHtml(description) %></p>

            <form action="<%= contextPath %>/submit-answer"
                  method="post">

                <input type="hidden"
                       name="missionId"
                       value="<%= escapeHtml(missionId) %>">

                <label class="answer-option">
                    <input type="radio"
                           name="answer"
                           value="A"
                           required>

                    A. <%= escapeHtml(optionA) %>
                </label>

                <label class="answer-option">
                    <input type="radio"
                           name="answer"
                           value="B">

                    B. <%= escapeHtml(optionB) %>
                </label>

                <label class="answer-option">
                    <input type="radio"
                           name="answer"
                           value="C">

                    C. <%= escapeHtml(optionC) %>
                </label>

                <label class="answer-option">
                    <input type="radio"
                           name="answer"
                           value="D">

                    D. <%= escapeHtml(optionD) %>
                </label>

                <button type="submit"
                        class="submit-answer-btn">

                    Submit Answer

                </button>

            </form>

        </div>

        <% } %>

    <% } %>

</main>

</body>
</html>
