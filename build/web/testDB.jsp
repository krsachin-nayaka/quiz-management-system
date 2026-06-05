<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="database.DatabaseConnection"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.Statement"%>
<%@page import="java.sql.ResultSet"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Database Test</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
    </head>
    <body>
        <div class="container mt-5">
            <h2>Database Connection Test</h2>
            <%
                try {
                    // Test database connection
                    Connection conn = DatabaseConnection.getConnection();
                    out.println("<div class='alert alert-success'>Database connection successful!</div>");
                    
                    // Test table creation
                    try (Statement stmt = conn.createStatement()) {
                        // Check if users table exists
                        ResultSet rs = stmt.executeQuery("SELECT name FROM sqlite_master WHERE type='table' AND name='users'");
                        if (rs.next()) {
                            out.println("<div class='alert alert-success'>Users table exists!</div>");
                            
                            // Count users
                            rs = stmt.executeQuery("SELECT COUNT(*) as count FROM users");
                            if (rs.next()) {
                                out.println("<div class='alert alert-info'>Number of users: " + rs.getInt("count") + "</div>");
                            }
                        } else {
                            out.println("<div class='alert alert-warning'>Users table does not exist!</div>");
                        }
                    }
                    
                    conn.close();
                } catch (Exception e) {
                    out.println("<div class='alert alert-danger'>Error: " + e.getMessage() + "</div>");
                    e.printStackTrace();
                }
            %>
        </div>
    </body>
</html> 