<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="models.User"%>
<%@page import="models.Quiz"%>
<%@page import="models.Question"%>
<%@page import="models.Result"%>
<%@page import="java.util.List"%>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || !user.getRole().equals("student")) {
        response.sendRedirect("../login.jsp");
        return;
    }

    String quizId = request.getParameter("quizId");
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
    int score = 0;
    int totalQuestions = questions.size();

    for (Question question : questions) {
        String answer = request.getParameter("answer" + question.getId());
        if (answer != null && answer.equals(question.getCorrectAnswer())) {
            score++;
        }
    }

    // Save the result
    Result result = new Result(user.getId(), quiz.getId(), score, totalQuestions);
    if (result.save()) {
        response.sendRedirect("quizResult.jsp?id=" + result.getId());
    } else {
        response.sendRedirect("availableQuizzes.jsp?error=Failed to save quiz result");
    }
%> 