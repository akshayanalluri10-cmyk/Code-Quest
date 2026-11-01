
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
    String error =
        (String) request.getAttribute("error");
%>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Admin Login - CodeQuest</title>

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
                <a href="<%= request.getContextPath() %>/login.jsp">
                    Student Login
                </a>
            </li>

            <li>
                <a href="<%= request.getContextPath() %>/admin-login.jsp">
                    Admin Login
                </a>
            </li>
        </ul>
    </nav>
</header>

<main class="form-section">

    <div class="form-container">

        <h2>Admin Login</h2>

        <p class="form-subtitle">
            Welcome to the CodeQuest Admin Panel
        </p>

        <% if (error != null) { %>
            <p class="error-message">
                <%= escapeHtml(error) %>
            </p>
        <% } %>

        <form action="<%= request.getContextPath() %>/admin-login"
              method="post">

            <div class="form-group">
                <label for="username">
                    Admin Username
                </label>

                <input type="text"
                       id="username"
                       name="username"
                       placeholder="Enter admin username"
                       required>
            </div>

            <div class="form-group">
                <label for="password">
                    Password
                </label>

                <input type="password"
                       id="password"
                       name="password"
                       placeholder="Enter admin password"
                       required>
            </div>

            <button type="submit" class="register-btn">
                Admin Login
            </button>

        </form>

    </div>

</main>

</body>
</html>
