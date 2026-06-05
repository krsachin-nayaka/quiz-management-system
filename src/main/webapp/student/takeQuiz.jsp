<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="models.User"%>
<%@page import="models.Quiz"%>
<%@page import="models.Question"%>
<%@page import="java.util.List"%>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || !user.getRole().equals("student")) {
        response.sendRedirect("../login.jsp");
        return;
    }

    String quizId = request.getParameter("id");
    if (quizId == null) {
        response.sendRedirect("availableQuizzes.jsp");
        return;
    }

    Quiz quiz = Quiz.getQuizById(Integer.parseInt(quizId));
    if (quiz == null) {
        response.sendRedirect("availableQuizzes.jsp");
        return;
    }

    List<Question> questions = Question.getQuestionsByQuizId(quiz.getId());
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Take Quiz - Quiz App</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    </head>
    <body>
        <nav class="navbar navbar-expand-lg navbar-dark bg-primary">
            <div class="container">
                <a class="navbar-brand" href="dashboard.jsp">Quiz App - Take Quiz</a>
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
                    <h4 class="mb-0"><%= quiz.getTitle() %></h4>
                    <p class="text-muted mb-0"><%= quiz.getDescription() %></p>
                </div>
                <div class="card-body">
                    <form action="submitQuiz.jsp" method="POST">
                        <input type="hidden" name="quizId" value="<%= quiz.getId() %>">
                        
                        <% for (int i = 0; i < questions.size(); i++) { 
                            Question question = questions.get(i);
                        %>
                            <div class="question-item mb-4 p-3 border rounded">
                                <h5>Question <%= i + 1 %></h5>
                                <p><%= question.getQuestionText() %></p>
                                <div class="options">
                                    <div class="form-check mb-2">
                                        <input class="form-check-input" type="radio" name="answer<%= question.getId() %>" 
                                               id="q<%= question.getId() %>a" value="A" required>
                                        <label class="form-check-label" for="q<%= question.getId() %>a">
                                            <%= question.getOptionA() %>
                                        </label>
                                    </div>
                                    <div class="form-check mb-2">
                                        <input class="form-check-input" type="radio" name="answer<%= question.getId() %>" 
                                               id="q<%= question.getId() %>b" value="B">
                                        <label class="form-check-label" for="q<%= question.getId() %>b">
                                            <%= question.getOptionB() %>
                                        </label>
                                    </div>
                                    <div class="form-check mb-2">
                                        <input class="form-check-input" type="radio" name="answer<%= question.getId() %>" 
                                               id="q<%= question.getId() %>c" value="C">
                                        <label class="form-check-label" for="q<%= question.getId() %>c">
                                            <%= question.getOptionC() %>
                                        </label>
                                    </div>
                                    <div class="form-check mb-2">
                                        <input class="form-check-input" type="radio" name="answer<%= question.getId() %>" 
                                               id="q<%= question.getId() %>d" value="D">
                                        <label class="form-check-label" for="q<%= question.getId() %>d">
                                            <%= question.getOptionD() %>
                                        </label>
                                    </div>
                                </div>
                            </div>
                        <% } %>

                        <div class="d-grid gap-2">
                            <button type="submit" class="btn btn-primary">Submit Quiz</button>
                        </div>
                    </form>
                </div>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html> 