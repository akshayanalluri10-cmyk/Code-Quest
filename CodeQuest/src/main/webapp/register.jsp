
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

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">

    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Student Registration - CodeQuest</title>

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
                <a href="<%= request.getContextPath() %>/register.jsp">
                    Register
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

        <h2>Student Registration</h2>

        <p class="form-subtitle">
            Create your CodeQuest account.
        </p>

        <%
            String error =
                (String) request.getAttribute("error");

            String success =
                (String) request.getAttribute("success");

            if (error != null) {
        %>

            <p class="error-message">
                <%= escapeHtml(error) %>
            </p>

        <%
            }

            if (success != null) {
        %>

            <p class="success-message">
                <%= escapeHtml(success) %>
            </p>

            <a href="<%= request.getContextPath() %>/login.jsp"
               class="register-btn">
                Go to Login
            </a>

        <%
            } else {
        %>

        <form action="<%= request.getContextPath() %>/register"
              method="post">

            <div class="form-group">

                <label for="username">Username</label>

                <input type="text"
                       id="username"
                       name="username"
                       placeholder="Enter username"
                       maxlength="50"
                       required>

            </div>

            <div class="form-group">

                <label for="email">Email</label>

                <input type="email"
                       id="email"
                       name="email"
                       placeholder="Enter email"
                       maxlength="100"
                       required>

            </div>

            <div class="form-group">

                <label for="password">Password</label>

                <input type="password"
                       id="password"
                       name="password"
                       placeholder="Enter password"
                       required>

            </div>

            <div class="form-group">

                <label for="confirmPassword">
                    Confirm Password
                </label>

                <input type="password"
                       id="confirmPassword"
                       name="confirmPassword"
                       placeholder="Confirm password"
                       required>

            </div>

            <button type="submit" class="register-btn">
                Register
            </button>

        </form>

        <p class="login-link">
            Already have an account?

            <a href="<%= request.getContextPath() %>/login.jsp">
                Login Here
            </a>
        </p>

        <%
            }
        %>

    </div>

</main>

</body>
</html>
