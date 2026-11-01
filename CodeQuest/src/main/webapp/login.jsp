
<%@ page contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport"
          content="width=device-width, initial-scale=1.0">

    <title>Student Login - CodeQuest</title>

    <link rel="stylesheet"
          href="${pageContext.request.contextPath}/style.css">
</head>
<body>

<header>
    <nav class="navbar">
        <h2 class="logo">CodeQuest</h2>

        <ul class="nav-links">
            <li><a href="index.html">Home</a></li>
            <li><a href="register.jsp">Register</a></li>
            <li><a href="login.jsp">Student Login</a></li>
            <li><a href="admin-login.jsp">Admin Login</a></li>
        </ul>
    </nav>
</header>

<main class="form-section">

    <div class="form-container">

        <h2>Student Login</h2>

        <p class="form-subtitle">
            Welcome back to CodeQuest!
        </p>

        <%
            String error =
                (String) request.getAttribute("error");

            if (error != null) {
        %>
            <p class="error-message">
                <%= error %>
            </p>
        <%
            }
        %>

        <form action="${pageContext.request.contextPath}/login"
              method="post">

            <div class="form-group">
                <label for="username">Username</label>

                <input type="text"
                       id="username"
                       name="username"
                       placeholder="Enter username"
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

            <button type="submit" class="register-btn">
                Login
            </button>
        </form>

        <p class="login-link">
            Don't have an account?
            <a href="register.jsp">Register Here</a>
        </p>

    </div>

</main>

</body>
</html>
