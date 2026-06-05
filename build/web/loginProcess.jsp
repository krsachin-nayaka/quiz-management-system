<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="models.User"%>
<%@page import="java.sql.SQLException"%>
<%
    String username = request.getParameter("username");
    String password = request.getParameter("password");
    
    System.out.println("Login attempt - Username: " + username);
    
    // Validate input
    if (username == null || username.trim().isEmpty() || 
        password == null || password.trim().isEmpty()) {
        System.out.println("Login failed - Empty username or password");
        response.sendRedirect("login.jsp?error=Please enter both username and password");
        return;
    }
    
    try {
        // Trim whitespace from input
        username = username.trim();
        password = password.trim();
        
        System.out.println("Attempting to find user: " + username);
        // First check if user exists
        User existingUser = User.findByUsername(username);
        if (existingUser == null) {
            System.out.println("User not found: " + username);
            response.sendRedirect("login.jsp?error=Invalid username or password");
            return;
        }
        
        System.out.println("User found, attempting authentication");
        // Attempt authentication
        User user = User.authenticate(username, password);
        
        if (user != null) {
            System.out.println("Login successful for user: " + username);
            // Store user in session
            session.setAttribute("user", user);
            session.setAttribute("username", user.getUsername());
            session.setAttribute("role", user.getRole());
            
            // Redirect based on role
            if ("teacher".equals(user.getRole())) {
                response.sendRedirect("teacher/dashboard.jsp");
            } else {
                response.sendRedirect("student/dashboard.jsp");
            }
        } else {
            System.out.println("Authentication failed for user: " + username);
            response.sendRedirect("login.jsp?error=Invalid username or password");
        }
    } catch (SQLException e) {
        System.out.println("Database error during login: " + e.getMessage());
        e.printStackTrace();
        response.sendRedirect("login.jsp?error=Database error occurred");
    } catch (Exception e) {
        System.out.println("Unexpected error during login: " + e.getMessage());
        e.printStackTrace();
        response.sendRedirect("login.jsp?error=An unexpected error occurred");
    }
%> 