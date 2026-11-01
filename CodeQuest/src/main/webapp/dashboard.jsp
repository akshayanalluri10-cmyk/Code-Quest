
<%@ page contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>

<%!
    private String escapeHtml(String value) {
        if (value == null) return "";

        return value.replace("&", "&amp;")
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
            request.getContextPath() + "/login.jsp"
        );
        return;
    }

    // Always load dashboard data through the Servlet
    if (request.getAttribute("username") == null &&
        request.getAttribute("error") == null) {

        response.sendRedirect(
            request.getContextPath() + "/dashboard"
        );
        return;
    }

    String username =
        (String) request.getAttribute("username");

    Integer totalXp =
        (Integer) request.getAttribute("totalXp");

    Integer playerLevel =
        (Integer) request.getAttribute("playerLevel");

    Integer completedMissions =
        (Integer) request.getAttribute("completedMissions");

    Integer progressXp =
        (Integer) request.getAttribute("progressXp");

    Integer remainingXp =
        (Integer) request.getAttribute("remainingXp");

    Integer progressPercent =
        (Integer) request.getAttribute("progressPercent");

    Integer nextLevel =
        (Integer) request.getAttribute("nextLevel");

    String error =
        (String) request.getAttribute("error");
%>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Student Dashboard - CodeQuest</title>

    <link rel="stylesheet"
          href="<%= request.getContextPath() %>/style.css">
</head>

<body>

<header>
    <nav class="navbar">

        <h2 class="logo">CodeQuest</h2>

        <ul class="nav-links">

            <li>
                <a href="<%= request.getContextPath() %>/index.html">
                    Home
                </a>
            </li>

            <li>
                <a href="<%= request.getContextPath() %>/missions">
                    Missions
                </a>
            </li>

            <li>
                <a href="<%= request.getContextPath() %>/leaderboard.jsp">
                    Leaderboard
                </a>
            </li>

            <li>
                <form action="<%= request.getContextPath() %>/logout"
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

        <% if (error != null) { %>

            <div class="dashboard-card">
                <p class="error-message">
                    <%= escapeHtml(error) %>
                </p>
            </div>

        <% } else { %>

            <h1>
                Welcome,
                <%= escapeHtml(username) %>!
            </h1>

            <p>
                Track your programming progress and
                complete more missions.
            </p>

            <div class="stats-container">

                <div class="stat-card">
                    <h3>Total XP</h3>
                    <h2><%= totalXp %></h2>
                    <p>Experience Points</p>
                </div>

                <div class="stat-card">
                    <h3>Current Level</h3>
                    <h2><%= playerLevel %></h2>
                    <p>Player Level</p>
                </div>

                <div class="stat-card">
                    <h3>Completed Missions</h3>
                    <h2><%= completedMissions %></h2>
                    <p>Correctly Completed</p>
                </div>

            </div>

            <div class="dashboard-card progress-card">

                <h2>Level Progress</h2>

                <p>
                    Progress toward Level
                    <%= nextLevel %>
                </p>

                <div class="progress-bar">

                    <div class="progress-fill"
                         style="width: <%= progressPercent %>%;">
                    </div>

                </div>

                <p>
                    <%= progressXp %> / 100 XP
                </p>

                <p>
                    <%= remainingXp %> XP remaining
                    to reach Level <%= nextLevel %>
                </p>

            </div>

            <div class="dashboard-card">

                <h2>Continue Learning</h2>

                <p>
                    Complete programming missions
                    to earn more XP.
                </p>

                <a href="<%= request.getContextPath() %>/missions"
   				class="register-btn">
    			Explore Missions
				</a>
            </div>

        <% } %>

    </div>

</main>

</body>
</html>
