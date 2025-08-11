<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Register - FoodieHub</title>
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
                <a href="LoginServlet" class="btn btn-secondary">Login</a>
            </div>
        </div>
    </nav>

    <div class="container" style="margin-top: 120px;">
        <div class="form-container fade-in">
            <div style="text-align: center; margin-bottom: 2rem;">
                <i class="fas fa-user-plus" style="font-size: 3rem; color: var(--primary-color); margin-bottom: 1rem;"></i>
                <h2>Join FoodieHub!</h2>
                <p style="color: var(--text-secondary);">Create your account to start ordering</p>
            </div>
            
            <% if (request.getAttribute("error") != null) { %>
                <div class="alert alert-error">
                    <i class="fas fa-exclamation-circle"></i>
                    <%= request.getAttribute("error") %>
                </div>
            <% } %>
            
            <form action="RegisterServlet" method="post" onsubmit="return validateForm()">
                <div class="form-group">
                    <label for="loginId">
                        <i class="fas fa-id-badge"></i> Customer ID *
                    </label>
                    <input type="text" id="loginId" name="loginId" required
                           value="<%= request.getAttribute("loginId") != null ? request.getAttribute("loginId") : "" %>"
                           placeholder="Pick customer id above <%= request.getAttribute("suggestedId") != null ? request.getAttribute("suggestedId") : 1001 %>"
                           onblur="validateCustomerId()">
                    <small id="customerIdError" class="validation-message"></small>
                </div>
                
                <div class="form-group">
                    <label for="name">
                        <i class="fas fa-user"></i> Full Name *
                    </label>
                    <input type="text" id="name" name="name" required 
                           value="<%= request.getAttribute("name") != null ? request.getAttribute("name") : "" %>"
                           placeholder="Enter your full name" onblur="validateName()">
                    <small id="nameError" class="validation-message"></small>
                </div>
                
                <div class="form-group">
                    <label for="email">
                        <i class="fas fa-envelope"></i> Email Address *
                    </label>
                    <input type="email" id="email" name="email" required 
                           value="<%= request.getAttribute("email") != null ? request.getAttribute("email") : "" %>"
                           placeholder="Enter your email address" onblur="validateEmail()">
                    <small id="emailError" class="validation-message"></small>
                </div>
                
                <div class="form-group">
                    <label for="address">
                        <i class="fas fa-map-marker-alt"></i> Address *
                    </label>
                    <textarea id="address" name="address" rows="3" required 
                              placeholder="Enter your complete address"><%= request.getAttribute("address") != null ? request.getAttribute("address") : "" %></textarea>
                </div>
                
                <div class="form-group">
                    <label for="phone">
                        <i class="fas fa-phone"></i> Phone Number *
                    </label>
                    <input type="tel" id="phone" name="phone" required 
                           value="<%= request.getAttribute("phone") != null ? request.getAttribute("phone") : "" %>"
                           placeholder="Enter 10-digit mobile number" onblur="validatePhone()">
                    <small id="phoneError" class="validation-message"></small>
                </div>
                
                <div class="form-group">
                    <label for="password">
                        <i class="fas fa-lock"></i> Password *
                    </label>
                    <input type="password" id="password" name="password" required
                           value="<%= request.getAttribute("password") != null ? request.getAttribute("password") : "" %>"
                           placeholder="Create a secure password">
                </div>
                
                <div class="form-group">
                    <button type="submit" class="btn btn-primary" style="width: 100%;">
                        <i class="fas fa-user-plus"></i> Create Account
                    </button>
                </div>
            </form>
            
            <div class="form-links">
                <p>Already have an account? <a href="LoginServlet">Sign in here</a></p>
            </div>
        </div>
    </div>

    <script>
        function validateForm() {
            let loginId = document.getElementById("loginId").value.trim();
            let name = document.getElementById("name").value.trim();
            let email = document.getElementById("email").value.trim();
            let address = document.getElementById("address").value.trim();
            let phone = document.getElementById("phone").value.trim();
            let password = document.getElementById("password").value.trim();
            
            if (!loginId || !name || !email || !address || !phone || !password) {
                alert("All fields are mandatory! Please fill in all fields.");
                return false;
            }
            
            // Validate Customer ID is numeric
            if (!isNumeric(loginId)) {
                alert("Customer ID must be a valid number! Please enter only digits.");
                return false;
            }
            
            let customerIdNum = parseInt(loginId);
            if (customerIdNum <= 0) {
                alert("Customer ID must be a positive number greater than 0!");
                return false;
            }
            
            if (customerIdNum < 1000) {
                alert("Customer ID must be at least 1000 or higher!");
                return false;
            }
            
            if (name.toLowerCase().includes("null")) {
                alert("Name cannot contain the word 'null'!");
                return false;
            }
            
            if (email.toLowerCase().includes("null")) {
                alert("Email cannot contain the word 'null'!");
                return false;
            }
            
            let emailPattern = /^[A-Za-z0-9+_.-]+@([A-Za-z0-9.-]+\.[A-Za-z]{2,})$/;
            if (!emailPattern.test(email)) {
                alert("Please enter a valid email address!");
                return false;
            }
            
            let phonePattern = /^[6-9]\d{9}$/;
            if (!phonePattern.test(phone)) {
                alert("Please enter a valid 10-digit Indian mobile number starting with 6, 7, 8, or 9!");
                return false;
            }
            
            if (isInvalidPhonePattern(phone)) {
                alert("Please enter a valid phone number! Repeated digits or sequential numbers are not allowed.");
                return false;
            }
            
            return true;
        }
        
        function isNumeric(str) {
            return /^\d+$/.test(str);
        }
        
        function isInvalidPhonePattern(phone) {
            if (/^(.)\1+$/.test(phone)) return true;
            if (phone === "1234567890" || phone === "0123456789") return true;
            return false;
        }
        
        function validateCustomerId() {
            let loginId = document.getElementById("loginId").value.trim();
            let customerIdError = document.getElementById("customerIdError");
            
            if (loginId) {
                if (!isNumeric(loginId)) {
                    customerIdError.textContent = "Customer ID must be a valid number";
                    customerIdError.style.color = "var(--danger-color)";
                } else {
                    let customerIdNum = parseInt(loginId);
                    if (customerIdNum <= 0) {
                        customerIdError.textContent = "Customer ID must be positive";
                        customerIdError.style.color = "var(--danger-color)";
                    } else if (customerIdNum < 1000) {
                        customerIdError.textContent = "Customer ID must be at least 1000";
                        customerIdError.style.color = "var(--danger-color)";
                    } else {
                        customerIdError.textContent = "✓ Valid Customer ID";
                        customerIdError.style.color = "var(--success-color)";
                    }
                }
            } else {
                customerIdError.textContent = "";
            }
        }
        
        function validateName() {
            let name = document.getElementById("name").value.trim();
            let nameError = document.getElementById("nameError");
            
            if (name) {
                if (name.toLowerCase().includes("null")) {
                    nameError.textContent = "Name cannot contain 'null'";
                    nameError.style.color = "var(--danger-color)";
                } else if (name.length < 2) {
                    nameError.textContent = "Name must be at least 2 characters";
                    nameError.style.color = "var(--danger-color)";
                } else {
                    nameError.textContent = "✓ Valid name";
                    nameError.style.color = "var(--success-color)";
                }
            } else {
                nameError.textContent = "";
            }
        }
        
        function validateEmail() {
            let email = document.getElementById("email").value.trim();
            let emailError = document.getElementById("emailError");
            
            if (email) {
                if (email.toLowerCase().includes("null")) {
                    emailError.textContent = "Email cannot contain 'null'";
                    emailError.style.color = "var(--danger-color)";
                } else {
                    let emailPattern = /^[A-Za-z0-9+_.-]+@([A-Za-z0-9.-]+\.[A-Za-z]{2,})$/;
                    if (!emailPattern.test(email)) {
                        emailError.textContent = "Invalid email format";
                        emailError.style.color = "var(--danger-color)";
                    } else {
                        emailError.textContent = "✓ Valid email format";
                        emailError.style.color = "var(--success-color)";
                    }
                }
            } else {
                emailError.textContent = "";
            }
        }
        
        function validatePhone() {
            let phone = document.getElementById("phone").value.trim();
            let phoneError = document.getElementById("phoneError");
            
            if (phone) {
                let phonePattern = /^[6-9]\d{9}$/;
                if (!phonePattern.test(phone) || isInvalidPhonePattern(phone)) {
                    phoneError.textContent = "Invalid phone number";
                    phoneError.style.color = "var(--danger-color)";
                } else {
                    phoneError.textContent = "✓ Valid phone number";
                    phoneError.style.color = "var(--success-color)";
                }
            } else {
                phoneError.textContent = "";
            }
        }
    </script>
</body>
</html>
