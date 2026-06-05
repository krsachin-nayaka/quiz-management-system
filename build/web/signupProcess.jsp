<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="models.User"%>
<%@page import="java.sql.SQLException"%>
<%
    try {
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");
        String email = request.getParameter("email");
        String role = request.getParameter("role");
        
        // Validate all required fields
        if (username == null || username.trim().isEmpty() ||
            password == null || password.trim().isEmpty() ||
            confirmPassword == null || confirmPassword.trim().isEmpty() ||
            email == null || email.trim().isEmpty() ||
            role == null || role.trim().isEmpty()) {
            response.sendRedirect("signup.jsp?error=Please fill in all fields");
            return;
        }
        
        // Validate password confirmation
        if (!password.equals(confirmPassword)) {
            response.sendRedirect("signup.jsp?error=Passwords do not match");
            return;
        }
        
        // Check if username already exists
        User existingUser = User.findByUsername(username.trim());
        if (existingUser != null) {
            response.sendRedirect("signup.jsp?error=Username already exists");
            return;
        }
        
        // Create and save the new user
        User user = new User(username.trim(), password.trim(), email.trim(), role.trim());
        
        if (user.save()) {
            // Registration successful
            session.setAttribute("user", user);
            if (role.equals("teacher")) {
                response.sendRedirect("teacher/dashboard.jsp");
            } else {
                response.sendRedirect("student/dashboard.jsp");
            }
        } else {
            // Registration failed
            response.sendRedirect("signup.jsp?error=Registration failed. Please try again.");
        }
    } catch (SQLException e) {
        // Log the error
        System.err.println("Database error during signup: " + e.getMessage());
        e.printStackTrace();
        response.sendRedirect("signup.jsp?error=Database error occurred. Please try again later.");
    } catch (Exception e) {
        // Log the error
        System.err.println("Error during signup: " + e.getMessage());
        e.printStackTrace();
        response.sendRedirect("signup.jsp?error=An unexpected error occurred. Please try again later.");
    }
%> 