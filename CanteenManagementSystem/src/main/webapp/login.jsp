<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Login - FoodieHub</title>
    <link rel="stylesheet" type="text/css" href="css/style.css">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
</head>
<body>
    <!-- Navigation -->
    <nav class="navbar">
        <div class="nav-container">
            <div class="nav-brand">
                <i class="fas fa-utensils"></i>
                <span>FoodieHub</span>
            </div>
            <div class="nav-auth">
                <a href="index.jsp" class="btn btn-outline">Home</a>
                <a href="RegisterServlet" class="btn btn-primary">Register</a>
            </div>
        </div>
    </nav>

    <div class="container" style="margin-top: 120px;">
        <div class="form-container fade-in">
            <div style="text-align: center; margin-bottom: 2rem;">
                <i class="fas fa-sign-in-alt" style="font-size: 3rem; color: var(--primary-color); margin-bottom: 1rem;"></i>
                <h2>Welcome Back!</h2>
                <p style="color: var(--text-secondary);">Sign in to your FoodieHub account</p>
            </div>
            
            <% if (request.getAttribute("error") != null) { %>
                <div class="alert alert-error">
                    <i class="fas fa-exclamation-circle"></i>
                    <%= request.getAttribute("error") %>
                </div>
            <% } %>
            
            <% if (request.getAttribute("success") != null) { %>
                <div class="alert alert-success">
                    <i class="fas fa-check-circle"></i>
                    <%= request.getAttribute("success") %>
                </div>
            <% } %>
            
            <form action="LoginServlet" method="post" onsubmit="return validateLoginForm()">
                <div class="form-group">
                    <label for="loginId">
                        <i class="fas fa-user"></i> User ID *
                    </label>
                    <input type="text" id="loginId" name="loginId" required 
                           placeholder="Enter your User ID">
                </div>
                
                <div class="form-group">
                    <label for="password">
                        <i class="fas fa-lock"></i> Password *
                    </label>
                    <input type="password" id="password" name="password" required 
                           placeholder="Enter your Password">
                </div>
                
                <div class="form-group">
                    <button type="submit" class="btn btn-primary" style="width: 100%;">
                        <i class="fas fa-sign-in-alt"></i> Login
                    </button>
                </div>
            </form>
            
            <div class="form-links">
                <p>Don't have an account? <a href="RegisterServlet">Create one here</a></p>
                <div style="background: var(--bg-secondary); padding: 1rem; border-radius: var(--radius-lg); margin-top: 1rem;">
                    <p style="margin: 0; font-size: 0.9rem;"><strong>Demo Login:</strong></p>
                    <p style="margin: 0.5rem 0 0 0; color: var(--primary-color); font-family: monospace;">
                        Admin: <code>admin / admin123</code>
                    </p>
                </div>
            </div>
        </div>
    </div>

    <script>
        function validateLoginForm() {
            let loginId = document.getElementById("loginId").value.trim();
            let password = document.getElementById("password").value.trim();
            
            if (!loginId || !password) {
                alert("Please enter both Login ID and Password!");
                return false;
            }
            
            return true;
        }
    </script>
</body>
</html>
