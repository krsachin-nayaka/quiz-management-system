<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="models.User"%>
<%@page import="models.Quiz"%>
<%@page import="models.Question"%>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || !user.getRole().equals("teacher")) {
        response.sendRedirect("../login.jsp");
        return;
    }

    String title = request.getParameter("title");
    String description = request.getParameter("description");
    String[] questions = request.getParameterValues("question[]");
    String[] optionA = request.getParameterValues("optionA[]");
    String[] optionB = request.getParameterValues("optionB[]");
    String[] optionC = request.getParameterValues("optionC[]");
    String[] optionD = request.getParameterValues("optionD[]");
    String[] correctAnswers = request.getParameterValues("correctAnswer[]");

    if (title != null && questions != null && questions.length > 0) {
        // Create and save the quiz
        Quiz quiz = new Quiz(title, description, user.getId());
        if (quiz.save()) {
            // Save all questions
            boolean allQuestionsSaved = true;
            for (int i = 0; i < questions.length; i++) {
                Question question = new Question(
                    quiz.getId(),
                    questions[i],
                    optionA[i],
                    optionB[i],
                    optionC[i],
                    optionD[i],
                    correctAnswers[i]
                );
                if (!question.save()) {
                    allQuestionsSaved = false;
                    break;
                }
            }

            if (allQuestionsSaved) {
                response.sendRedirect("manageQuizzes.jsp");
            } else {
                response.sendRedirect("createQuiz.jsp?error=Failed to save some questions");
            }
        } else {
            response.sendRedirect("createQuiz.jsp?error=Failed to create quiz");
        }
    } else {
        response.sendRedirect("createQuiz.jsp?error=Please fill in all required fields");
    }
%> 