
<%@ page contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>

<%
    jakarta.servlet.http.HttpSession studentSession =
        request.getSession(false);

    if (studentSession == null ||
        studentSession.getAttribute("studentId") == null) {

        response.sendRedirect(
            request.getContextPath() + "/login.jsp");
        return;
    }

    String username =
        (String) studentSession.getAttribute("username");
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>Student Dashboard - CodeQuest</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/style.css">
</head>

<body>

<header>
    <nav class="navbar">
        <h2 class="logo">CodeQuest</h2>

        <ul class="nav-links">
            <li><a href="index.html">Home</a></li>
            <li><a href="missions.jsp">Missions</a></li>
            <li><a href="leaderboard.jsp">Leaderboard</a></li>
            <li>
                <form action="${pageContext.request.contextPath}/logout"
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

        <h1>Welcome to CodeQuest!</h1>

        <h2>
            Hello,
            <%= username.replace("&", "&amp;")
                        .replace("<", "&lt;")
                        .replace(">", "&gt;")
                        .replace("\"", "&quot;")
                        .replace("'", "&#39;") %>!
        </h2>

        <p>
            You have successfully logged in.
        </p>

        <div class="dashboard-card">
            <h3>Your Coding Adventure Begins Here</h3>

            <p>
                Complete missions, earn XP,
                increase your level, and climb
                the leaderboard.
            </p>

            <a href="missions.jsp" class="register-btn">
                Explore Missions
            </a>
        </div>

    </div>

</main>

</body>
</html>
