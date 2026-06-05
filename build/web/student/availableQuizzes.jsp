<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="models.User"%>
<%@page import="models.Quiz"%>
<%@page import="java.util.List"%>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || !user.getRole().equals("student")) {
        response.sendRedirect("../login.jsp");
        return;
    }

    List<Quiz> quizzes = Quiz.getAvailableQuizzes();
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Available Quizzes - Quiz App</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    </head>
    <body>
        <nav class="navbar navbar-expand-lg navbar-dark bg-primary">
            <div class="container">
                <a class="navbar-brand" href="dashboard.jsp">Quiz App - Available Quizzes</a>
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                    <span class="navbar-toggler-icon"></span>
                </button>
                <div class="collapse navbar-collapse" id="navbarNav">
                    <ul class="navbar-nav ms-auto">
                        <li class="nav-item">
                            <span class="nav-link">Welcome, <%= user.getUsername() %></span>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="../logout.jsp">Logout</a>
                        </li>
                    </ul>
                </div>
            </div>
        </nav>

        <div class="container mt-4">
            <% if (request.getParameter("error") != null) { %>
                <div class="alert alert-danger" role="alert">
                    <%= request.getParameter("error") %>
                </div>
            <% } %>

            <div class="row">
                <% for (Quiz quiz : quizzes) { %>
                    <div class="col-md-4 mb-4">
                        <div class="card h-100">
                            <div class="card-body">
                                <h5 class="card-title"><%= quiz.getTitle() %></h5>
                                <p class="card-text"><%= quiz.getDescription() %></p>
                                <a href="takeQuiz.jsp?id=<%= quiz.getId() %>" class="btn btn-primary">Take Quiz</a>
                            </div>
                        </div>
                    </div>
                <% } %>
            </div>

            <% if (quizzes.isEmpty()) { %>
                <div class="text-center text-muted">
                    <p>No quizzes available at the moment.</p>
                </div>
            <% } %>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html> 