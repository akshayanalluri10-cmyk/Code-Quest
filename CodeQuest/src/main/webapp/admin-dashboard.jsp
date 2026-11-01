
<%@ page contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>

<%
    jakarta.servlet.http.HttpSession adminSession =
        request.getSession(false);

    if (adminSession == null ||
        adminSession.getAttribute("adminId") == null) {

        response.sendRedirect(
            request.getContextPath() + "/admin-login.jsp");
        return;
    }

    String adminName =
        (String) adminSession.getAttribute("adminUsername");

    String safeAdminName = adminName == null ? "Admin" :
        adminName.replace("&", "&amp;")
                 .replace("<", "&lt;")
                 .replace(">", "&gt;")
                 .replace("\"", "&quot;")
                 .replace("'", "&#39;");
%>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard - CodeQuest</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/style.css">
</head>

<body>

<header>
    <nav class="navbar">

        <h2 class="logo">CodeQuest Admin</h2>

        <ul class="nav-links">
            <li><a href="index.html">Home</a></li>

            <li>
                <form action="${pageContext.request.contextPath}/admin-logout"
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

        <h1>Admin Dashboard</h1>

        <h2>Welcome, <%= safeAdminName %>!</h2>

        <p>
            Manage the CodeQuest learning platform.
        </p>

<div class="dashboard-card">

    <h3>Administrator Panel</h3>

    <p>
        You have successfully logged in
        as an administrator.
    </p>

    <p>
        Create and manage programming questions
        for CodeQuest students.
    </p>

   
    <a href="<%= request.getContextPath() %>/add-question"
       class="register-btn">
        Add New Question
    </a>
    
    <a href="<%= request.getContextPath() %>/view-questions"
   class="register-btn">
    View All Questions
</a>

</div>

    </div>

</main>

</body>
</html>
