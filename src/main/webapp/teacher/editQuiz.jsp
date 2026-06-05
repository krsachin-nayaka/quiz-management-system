<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="models.User"%>
<%@page import="models.Quiz"%>
<%@page import="models.Question"%>
<%@page import="java.util.List"%>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || !user.getRole().equals("teacher")) {
        response.sendRedirect("../login.jsp");
        return;
    }

    String quizId = request.getParameter("id");
    if (quizId == null) {
        response.sendRedirect("manageQuizzes.jsp");
        return;
    }

    Quiz quiz = Quiz.getQuizById(Integer.parseInt(quizId));
    if (quiz == null || quiz.getTeacherId() != user.getId()) {
        response.sendRedirect("manageQuizzes.jsp");
        return;
    }

    List<Question> questions = Question.getQuestionsByQuizId(quiz.getId());
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Edit Quiz - Quiz App</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    </head>
    <body>
        <nav class="navbar navbar-expand-lg navbar-dark bg-primary">
            <div class="container">
                <a class="navbar-brand" href="dashboard.jsp">Quiz App - Edit Quiz</a>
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
                    <h4 class="mb-0">Edit Quiz</h4>
                </div>
                <div class="card-body">
                    <form action="updateQuiz.jsp" method="POST">
                        <input type="hidden" name="quizId" value="<%= quiz.getId() %>">
                        
                        <div class="mb-3">
                            <label for="title" class="form-label">Quiz Title</label>
                            <input type="text" class="form-control" id="title" name="title" 
                                   value="<%= quiz.getTitle() %>" required>
                        </div>
                        <div class="mb-3">
                            <label for="description" class="form-label">Description</label>
                            <textarea class="form-control" id="description" name="description" 
                                      rows="3"><%= quiz.getDescription() %></textarea>
                        </div>

                        <div id="questions-container">
                            <h5 class="mt-4">Questions</h5>
                            <% for (int i = 0; i < questions.size(); i++) { 
                                Question question = questions.get(i);
                            %>
                                <div class="question-item mb-4 p-3 border rounded">
                                    <input type="hidden" name="questionId[]" value="<%= question.getId() %>">
                                    <div class="mb-3">
                                        <label class="form-label">Question <%= i + 1 %></label>
                                        <input type="text" class="form-control" name="question[]" 
                                               value="<%= question.getQuestionText() %>" required>
                                    </div>
                                    <div class="row">
                                        <div class="col-md-6 mb-3">
                                            <label class="form-label">Option A</label>
                                            <input type="text" class="form-control" name="optionA[]" 
                                                   value="<%= question.getOptionA() %>" required>
                                        </div>
                                        <div class="col-md-6 mb-3">
                                            <label class="form-label">Option B</label>
                                            <input type="text" class="form-control" name="optionB[]" 
                                                   value="<%= question.getOptionB() %>" required>
                                        </div>
                                        <div class="col-md-6 mb-3">
                                            <label class="form-label">Option C</label>
                                            <input type="text" class="form-control" name="optionC[]" 
                                                   value="<%= question.getOptionC() %>" required>
                                        </div>
                                        <div class="col-md-6 mb-3">
                                            <label class="form-label">Option D</label>
                                            <input type="text" class="form-control" name="optionD[]" 
                                                   value="<%= question.getOptionD() %>" required>
                                        </div>
                                    </div>
                                    <div class="mb-3">
                                        <label class="form-label">Correct Answer</label>
                                        <select class="form-select" name="correctAnswer[]" required>
                                            <option value="A" <%= question.getCorrectAnswer().equals("A") ? "selected" : "" %>>Option A</option>
                                            <option value="B" <%= question.getCorrectAnswer().equals("B") ? "selected" : "" %>>Option B</option>
                                            <option value="C" <%= question.getCorrectAnswer().equals("C") ? "selected" : "" %>>Option C</option>
                                            <option value="D" <%= question.getCorrectAnswer().equals("D") ? "selected" : "" %>>Option D</option>
                                        </select>
                                    </div>
                                    <button type="button" class="btn btn-danger btn-sm" 
                                            onclick="this.parentElement.remove()">Remove Question</button>
                                </div>
                            <% } %>
                        </div>

                        <button type="button" class="btn btn-secondary" onclick="addQuestion()">Add Question</button>
                        <button type="submit" class="btn btn-primary">Update Quiz</button>
                    </form>
                </div>
            </div>
        </div>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
        <script>
            function addQuestion() {
                const container = document.getElementById('questions-container');
                const questionCount = container.getElementsByClassName('question-item').length + 1;
                const questionDiv = document.createElement('div');
                questionDiv.className = 'question-item mb-4 p-3 border rounded';
                questionDiv.innerHTML = `
                    <input type="hidden" name="questionId[]" value="0">
                    <div class="mb-3">
                        <label class="form-label">Question ${questionCount}</label>
                        <input type="text" class="form-control" name="question[]" required>
                    </div>
                    <div class="row">
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Option A</label>
                            <input type="text" class="form-control" name="optionA[]" required>
                        </div>
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Option B</label>
                            <input type="text" class="form-control" name="optionB[]" required>
                        </div>
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Option C</label>
                            <input type="text" class="form-control" name="optionC[]" required>
                        </div>
                        <div class="col-md-6 mb-3">
                            <label class="form-label">Option D</label>
                            <input type="text" class="form-control" name="optionD[]" required>
                        </div>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Correct Answer</label>
                        <select class="form-select" name="correctAnswer[]" required>
                            <option value="A">Option A</option>
                            <option value="B">Option B</option>
                            <option value="C">Option C</option>
                            <option value="D">Option D</option>
                        </select>
                    </div>
                    <button type="button" class="btn btn-danger btn-sm" onclick="this.parentElement.remove()">Remove Question</button>
                `;
                container.appendChild(questionDiv);
            }
        </script>
    </body>
</html> 