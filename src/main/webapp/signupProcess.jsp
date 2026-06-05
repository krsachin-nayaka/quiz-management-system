<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="models.User"%>
<%
    String username = request.getParameter("username");
    String email = request.getParameter("email");
    String password = request.getParameter("password");
    String confirmPassword = request.getParameter("confirmPassword");
    String role = request.getParameter("role");
    
    if (username != null && email != null && password != null && confirmPassword != null && role != null) {
        if (!password.equals(confirmPassword)) {
            response.sendRedirect("signup.jsp?error=Passwords do not match");
            return;
        }
        
        User user = new User(username, password, email, role);
        if (user.save()) {
            response.sendRedirect("login.jsp");
        } else {
            response.sendRedirect("signup.jsp?error=Registration failed. Username or email might already exist.");
        }
    } else {
        response.sendRedirect("signup.jsp");
    }
%> 