<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="models.User"%>
<%@page import="models.Result"%>
<%@page import="models.Quiz"%>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || !user.getRole().equals("student")) {
        response.sendRedirect("../login.jsp");
        return;
    }

    String resultId = request.getParameter("id");
    if (resultId == null) {
        response.sendRedirect("myResults.jsp");
        return;
    }

    Result result = Result.getResultById(Integer.parseInt(resultId));
    if (result == null || result.getStudentId() != user.getId()) {
        response.sendRedirect("myResults.jsp");
        return;
    }

    Quiz quiz = Quiz.getQuizById(result.getQuizId());
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Quiz Result - Quiz App</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    </head>
    <body>
        <nav class="navbar navbar-expand-lg navbar-dark bg-primary">
            <div class="container">
                <a class="navbar-brand" href="dashboard.jsp">Quiz App - Quiz Result</a>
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
            <div class="card">
                <div class="card-header">
                    <h4 class="mb-0">Quiz Result</h4>
                </div>
                <div class="card-body">
                    <div class="row mb-4">
                        <div class="col-md-6">
                            <h5><%= quiz.getTitle() %></h5>
                            <p class="text-muted"><%= quiz.getDescription() %></p>
                        </div>
                        <div class="col-md-6 text-md-end">
                            <p class="mb-1">Completed on: <%= result.getCompletedAt() %></p>
                        </div>
                    </div>

                    <div class="row">
                        <div class="col-md-6">
                            <div class="card bg-light">
                                <div class="card-body text-center">
                                    <h3 class="mb-3">Your Score</h3>
                                    <div class="display-4 mb-3">
                                        <%= result.getScore() %> / <%= result.getTotalQuestions() %>
                                    </div>
                                    <div class="progress mb-3" style="height: 25px;">
                                        <div class="progress-bar" role="progressbar" 
                                             style="width: <%= (result.getScore() * 100.0 / result.getTotalQuestions()) %>%"
                                             aria-valuenow="<%= (result.getScore() * 100.0 / result.getTotalQuestions()) %>" 
                                             aria-valuemin="0" aria-valuemax="100">
                                            <%= String.format("%.1f", (result.getScore() * 100.0 / result.getTotalQuestions())) %>%
                                        </div>
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="col-md-6">
                            <div class="card bg-light">
                                <div class="card-body">
                                    <h5 class="mb-3">Performance Summary</h5>
                                    <ul class="list-unstyled">
                                        <li class="mb-2">
                                            <strong>Correct Answers:</strong> <%= result.getScore() %>
                                        </li>
                                        <li class="mb-2">
                                            <strong>Incorrect Answers:</strong> <%= result.getTotalQuestions() - result.getScore() %>
                                        </li>
                                        <li class="mb-2">
                                            <strong>Total Questions:</strong> <%= result.getTotalQuestions() %>
                                        </li>
                                        <li>
                                            <strong>Percentage:</strong> <%= String.format("%.1f", (result.getScore() * 100.0 / result.getTotalQuestions())) %>%
                                        </li>
                                    </ul>
                                </div>
                            </div>
                        </div>
                    </div>

                    <div class="text-center mt-4">
                        <a href="availableQuizzes.jsp" class="btn btn-primary">Take Another Quiz</a>
                        <a href="myResults.jsp" class="btn btn-secondary">View All Results</a>
                    </div>
                </div>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html> 