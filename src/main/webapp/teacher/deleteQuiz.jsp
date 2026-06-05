<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="models.User"%>
<%@page import="models.Quiz"%>
<%
    User user = (User) session.getAttribute("user");
    if (user == null || !user.getRole().equals("teacher")) {
        response.sendRedirect("../login.jsp");
        return;
    }

    String quizId = request.getParameter("quizId");
    if (quizId != null) {
        Quiz quiz = Quiz.getQuizById(Integer.parseInt(quizId));
        if (quiz != null && quiz.getTeacherId() == user.getId()) {
            if (quiz.delete()) {
                response.sendRedirect("manageQuizzes.jsp");
            } else {
                response.sendRedirect("manageQuizzes.jsp?error=Failed to delete quiz");
            }
        } else {
            response.sendRedirect("manageQuizzes.jsp");
        }
    } else {
        response.sendRedirect("manageQuizzes.jsp");
    }
%> 