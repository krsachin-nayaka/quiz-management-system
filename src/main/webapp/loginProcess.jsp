<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="models.User"%>
<%
    String username = request.getParameter("username");
    String password = request.getParameter("password");
    String role = request.getParameter("role");
    
    if (username != null && password != null && role != null) {
        User user = User.authenticate(username, password);
        
        if (user != null && user.getRole().equals(role)) {
            session.setAttribute("user", user);
            if (role.equals("teacher")) {
                response.sendRedirect("teacher/dashboard.jsp");
            } else {
                response.sendRedirect("student/dashboard.jsp");
            }
        } else {
            response.sendRedirect("login.jsp?error=1");
        }
    } else {
        response.sendRedirect("login.jsp");
    }
%> 