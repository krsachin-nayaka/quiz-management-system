<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="models.User"%>
<%
    User user = (User) session.getAttribute("user");
    if (user != null) {
        // User is logged in, redirect to appropriate dashboard
        if (user.getRole().equals("teacher")) {
            response.sendRedirect("teacher/dashboard.jsp");
        } else {
            response.sendRedirect("student/dashboard.jsp");
        }
    }
%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>Quiz Application - Welcome</title>
        <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/css/bootstrap.min.css" rel="stylesheet">
        <style>
            .hero-section {
                background: linear-gradient(135deg, #6B73FF 0%, #000DFF 100%);
                color: white;
                padding: 100px 0;
                margin-bottom: 50px;
            }
            .feature-card {
                border: none;
                border-radius: 10px;
                box-shadow: 0 4px 6px rgba(0, 0, 0, 0.1);
                transition: transform 0.3s ease;
            }
            .feature-card:hover {
                transform: translateY(-5px);
            }
        </style>
    </head>
    <body>
        <!-- Navigation -->
        <nav class="navbar navbar-expand-lg navbar-dark bg-dark">
            <div class="container">
                <a class="navbar-brand" href="index.jsp">Quiz Application</a>
                <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarNav">
                    <span class="navbar-toggler-icon"></span>
                </button>
                <div class="collapse navbar-collapse" id="navbarNav">
                    <ul class="navbar-nav ms-auto">
                        <li class="nav-item">
                            <a class="nav-link" href="login.jsp">Login</a>
                        </li>
                        <li class="nav-item">
                            <a class="nav-link" href="signup.jsp">Sign Up</a>
                        </li>
                    </ul>
                </div>
            </div>
        </nav>

        <!-- Hero Section -->
        <section class="hero-section">
            <div class="container text-center">
                <h1 class="display-4 mb-4">Welcome to Quiz Application</h1>
                <p class="lead mb-4">Create, take, and manage quizzes with ease</p>
                <div class="d-flex justify-content-center gap-3">
                    <a href="login.jsp" class="btn btn-light btn-lg">Login</a>
                    <a href="signup.jsp" class="btn btn-outline-light btn-lg">Sign Up</a>
                </div>
            </div>
        </section>

        <!-- Features Section -->
        <section class="container mb-5">
            <div class="row g-4">
                <div class="col-md-4">
                    <div class="card feature-card h-100">
                        <div class="card-body text-center p-4">
                            <h3 class="card-title h4 mb-3">For Teachers</h3>
                            <p class="card-text">Create and manage quizzes, track student progress, and analyze results.</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card feature-card h-100">
                        <div class="card-body text-center p-4">
                            <h3 class="card-title h4 mb-3">For Students</h3>
                            <p class="card-text">Take quizzes, view your results, and track your progress over time.</p>
                        </div>
                    </div>
                </div>
                <div class="col-md-4">
                    <div class="card feature-card h-100">
                        <div class="card-body text-center p-4">
                            <h3 class="card-title h4 mb-3">Easy to Use</h3>
                            <p class="card-text">Simple and intuitive interface for both teachers and students.</p>
                        </div>
                    </div>
                </div>
            </div>
        </section>

        <!-- Footer -->
        <footer class="bg-dark text-light py-4">
            <div class="container text-center">
                <p class="mb-0">&copy; 2024 Quiz Application. All rights reserved.</p>
            </div>
        </footer>

        <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.1.3/dist/js/bootstrap.bundle.min.js"></script>
    </body>
</html> 