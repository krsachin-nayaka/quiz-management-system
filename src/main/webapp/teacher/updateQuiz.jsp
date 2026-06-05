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

    String quizId = request.getParameter("quizId");
    String title = request.getParameter("title");
    String description = request.getParameter("description");
    String[] questionIds = request.getParameterValues("questionId[]");
    String[] questions = request.getParameterValues("question[]");
    String[] optionA = request.getParameterValues("optionA[]");
    String[] optionB = request.getParameterValues("optionB[]");
    String[] optionC = request.getParameterValues("optionC[]");
    String[] optionD = request.getParameterValues("optionD[]");
    String[] correctAnswers = request.getParameterValues("correctAnswer[]");

    if (quizId != null && title != null && questions != null && questions.length > 0) {
        Quiz quiz = Quiz.getQuizById(Integer.parseInt(quizId));
        if (quiz != null && quiz.getTeacherId() == user.getId()) {
            // Update quiz details
            quiz.setTitle(title);
            quiz.setDescription(description);
            if (quiz.update()) {
                // Update or add questions
                boolean allQuestionsSaved = true;
                for (int i = 0; i < questions.length; i++) {
                    Question question;
                    int questionId = Integer.parseInt(questionIds[i]);
                    if (questionId > 0) {
                        // Update existing question
                        question = Question.getQuestionById(questionId);
                        if (question != null) {
                            question.setQuestionText(questions[i]);
                            question.setOptionA(optionA[i]);
                            question.setOptionB(optionB[i]);
                            question.setOptionC(optionC[i]);
                            question.setOptionD(optionD[i]);
                            question.setCorrectAnswer(correctAnswers[i]);
                            if (!question.update()) {
                                allQuestionsSaved = false;
                                break;
                            }
                        }
                    } else {
                        // Add new question
                        question = new Question(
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
                }

                if (allQuestionsSaved) {
                    response.sendRedirect("manageQuizzes.jsp");
                } else {
                    response.sendRedirect("editQuiz.jsp?id=" + quizId + "&error=Failed to update some questions");
                }
            } else {
                response.sendRedirect("editQuiz.jsp?id=" + quizId + "&error=Failed to update quiz");
            }
        } else {
            response.sendRedirect("manageQuizzes.jsp");
        }
    } else {
        response.sendRedirect("manageQuizzes.jsp");
    }
%> 