
<%@ page contentType="text/html; charset=UTF-8"
         pageEncoding="UTF-8" %>

<%
    // Prevent direct access without admin login
    if (session.getAttribute("adminId") == null) {
        response.sendRedirect(
            request.getContextPath() + "/admin-login.jsp"
        );
        return;
    }

    String error = (String) request.getAttribute("error");

    String success =
        (String) session.getAttribute("questionSuccess");

    if (success != null) {
        session.removeAttribute("questionSuccess");
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Add Question - CodeQuest</title>

    <link rel="stylesheet"
          href="<%= request.getContextPath() %>/style.css">
</head>

<body>

    <nav class="navbar">

        <div class="logo">CodeQuest</div>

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

    <main class="form-section">

        <div class="form-container question-form">

            <h2>Create New Mission</h2>

            <p class="form-subtitle">
                Add a new programming question for students.
            </p>

            <% if (error != null) { %>
                <div class="error-message">
                    <%= error %>
                </div>
            <% } %>

            <% if (success != null) { %>
                <div class="success-message">
                    <%= success %>
                </div>
            <% } %>

            <form action="<%= request.getContextPath() %>/add-question"
                  method="post">

                <div class="form-group">
                    <label for="title">Question Title</label>

                    <input type="text"
                           id="title"
                           name="title"
                           maxlength="200"
                           placeholder="Enter question title"
                           required>
                </div>

                <div class="form-group">
                    <label for="description">
                        Question Description
                    </label>

                    <textarea id="description"
                              name="description"
                              rows="4"
                              placeholder="Enter question description"
                              required></textarea>
                </div>

                <div class="form-row">

                    <div class="form-group">
                        <label for="category">Category</label>

                        <select id="category"
                                name="category"
                                required>

                            <option value="">Select Category</option>
                            <option value="Java">Java</option>
                            <option value="SQL">SQL</option>
                            <option value="DSA">DSA</option>

                        </select>
                    </div>

                    <div class="form-group">
                        <label for="difficulty">
                            Difficulty Level
                        </label>

                        <select id="difficulty"
                                name="difficulty"
                                required>

                            <option value="">Select Difficulty</option>
                            <option value="Easy">Easy</option>
                            <option value="Medium">Medium</option>
                            <option value="Hard">Hard</option>

                        </select>
                    </div>

                </div>

                <h3 class="question-section-title">
                    Answer Choices
                </h3>

                <div class="form-group">
                    <label for="option_a">Option A</label>

                    <input type="text"
                           id="option_a"
                           name="option_a"
                           maxlength="500"
                           placeholder="Enter option A"
                           required>
                </div>

                <div class="form-group">
                    <label for="option_b">Option B</label>

                    <input type="text"
                           id="option_b"
                           name="option_b"
                           maxlength="500"
                           placeholder="Enter option B"
                           required>
                </div>

                <div class="form-group">
                    <label for="option_c">Option C</label>

                    <input type="text"
                           id="option_c"
                           name="option_c"
                           maxlength="500"
                           placeholder="Enter option C"
                           required>
                </div>

                <div class="form-group">
                    <label for="option_d">Option D</label>

                    <input type="text"
                           id="option_d"
                           name="option_d"
                           maxlength="500"
                           placeholder="Enter option D"
                           required>
                </div>

                <div class="form-row">

                    <div class="form-group">
                        <label for="correct_answer">
                            Correct Answer
                        </label>

                        <select id="correct_answer"
                                name="correct_answer"
                                required>

                            <option value="">
                                Select Correct Answer
                            </option>

                            <option value="A">Option A</option>
                            <option value="B">Option B</option>
                            <option value="C">Option C</option>
                            <option value="D">Option D</option>

                        </select>
                    </div>

                    <div class="form-group">
                        <label for="xp_reward">
                            XP Reward
                        </label>

                        <input type="number"
                               id="xp_reward"
                               name="xp_reward"
                               min="1"
                               max="1000"
                               value="10"
                               required>
                    </div>

                </div>

                <button type="submit" class="register-btn">
                    Save Question
                </button>

            </form>

            <p class="login-link">
                <a href="<%= request.getContextPath() %>/admin-dashboard.jsp">
                    Back to Dashboard
                </a>
            </p>

        </div>

    </main>

</body>
</html>
