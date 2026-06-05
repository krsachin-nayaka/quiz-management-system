<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="models.User"%>
<%@page import="models.Quiz"%>
<%@page import="models.Result"%>
<%@page import="java.util.List"%>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || !user.getRole().equals("teacher")) {
        response.sendRedirect("../login.jsp");
        return;
    }

    String quizId = request.getParameter("id");
    List<Result> results = new ArrayList<>();
    Quiz quiz = null;

    try {
        if (quizId != null && !quizId.trim().isEmpty()) {
            quiz = Quiz.getQuizById(Integer.parseInt(quizId));
            if (quiz != null && quiz.getTeacherId() == user.getId()) {
                results = Result.getResultsByQuiz(quiz.getId());
                if (results == null) {
                    results = new ArrayList<>();
                }
            } else {
                response.sendRedirect("dashboard.jsp");
                return;
            }
        }
    } catch (NumberFormatException e) {
        // Invalid quiz ID format
        response.sendRedirect("dashboard.jsp");
        return;
    } catch (Exception e) {
        e.printStackTrace();
        // Handle any other errors gracefully
        request.setAttribute("error", "An error occurred while fetching results.");
    }
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>View Results - Quiz App</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    </head>
    <body>
        <nav class="navbar navbar-expand-lg navbar-dark bg-primary">
            <div class="container">
                <a class="navbar-brand" href="dashboard.jsp">Quiz App - View Results</a>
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
                <div class="card-header d-flex justify-content-between align-items-center">
                    <h4 class="mb-0">
                        <% if (quiz != null) { %>
                            Results for: <%= quiz.getTitle() %>
                        <% } else { %>
                            Select a Quiz to View Results
                        <% } %>
                    </h4>
                    <div class="dropdown">
                        <button class="btn btn-secondary dropdown-toggle" type="button" id="quizDropdown" 
                                data-bs-toggle="dropdown" aria-expanded="false">
                            Select Quiz
                        </button>
                        <ul class="dropdown-menu" aria-labelledby="quizDropdown">
                            <% for (Quiz q : Quiz.getQuizzesByTeacher(user.getId())) { %>
                                <li>
                                    <a class="dropdown-item" href="?id=<%= q.getId() %>">
                                        <%= q.getTitle() %>
                                    </a>
                                </li>
                            <% } %>
                        </ul>
                    </div>
                </div>
                <div class="card-body">
                    <% if (request.getAttribute("error") != null) { %>
                        <div class="alert alert-danger" role="alert">
                            <%= request.getAttribute("error") %>
                        </div>
                    <% } %>
                    <% if (quiz != null) { %>
                        <div class="table-responsive">
                            <table class="table">
                                <thead>
                                    <tr>
                                        <th>Student</th>
                                        <th>Score</th>
                                        <th>Total Questions</th>
                                        <th>Percentage</th>
                                        <th>Completed At</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <% if (results.isEmpty()) { %>
                                        <tr>
                                            <td colspan="5" class="text-center">No results found for this quiz.</td>
                                        </tr>
                                    <% } else { %>
                                        <% for (Result result : results) { %>
                                            <tr>
                                                <td><%= result.getStudentName() != null ? result.getStudentName() : "Unknown Student" %></td>
                                                <td><%= result.getScore() %></td>
                                                <td><%= result.getTotalQuestions() %></td>
                                                <td>
                                                    <% if (result.getTotalQuestions() > 0) { %>
                                                        <div class="progress" style="height: 20px;">
                                                            <div class="progress-bar" role="progressbar" 
                                                                 style="width: <%= (result.getScore() * 100.0 / result.getTotalQuestions()) %>%"
                                                                 aria-valuenow="<%= (result.getScore() * 100.0 / result.getTotalQuestions()) %>" 
                                                                 aria-valuemin="0" aria-valuemax="100">
                                                                <%= String.format("%.1f", (result.getScore() * 100.0 / result.getTotalQuestions())) %>%
                                                            </div>
                                                        </div>
                                                    <% } else { %>
                                                        N/A
                                                    <% } %>
                                                </td>
                                                <td><%= result.getCompletedAt() != null ? result.getCompletedAt() : "N/A" %></td>
                                            </tr>
                                        <% } %>
                                    <% } %>
                                </tbody>
                            </table>
                        </div>
                    <% } else { %>
                        <p class="text-center text-muted">Please select a quiz to view its results.</p>
                    <% } %>
                </div>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html>