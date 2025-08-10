<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.canteen.model.Customer" %>
<%
    if (session == null || session.getAttribute("customer") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    Customer customer = (Customer) session.getAttribute("customer");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Customer Dashboard - FoodieHub</title>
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
                <span style="margin-right: 1rem; color: var(--text-secondary);">
                    <i class="fas fa-user-circle"></i> <%= customer.getName() %>
                </span>
                <a href="logout.jsp" class="btn btn-outline">
                    <i class="fas fa-sign-out-alt"></i> Logout
                </a>
            </div>
        </div>
    </nav>

    <div class="container" style="margin-top: 120px;">
        <div class="dashboard-header fade-in">
            <div>
                <h1><i class="fas fa-tachometer-alt"></i> Customer Dashboard</h1>
                <p>Welcome back, <%= customer.getName() %>! Ready to order some delicious food?</p>
            </div>
        </div>
        
        <div class="dashboard-menu slide-up">
            <div class="menu-item">
                <div style="font-size: 3rem; color: var(--primary-color); margin-bottom: 1rem;">
                    <i class="fas fa-book-open"></i>
                </div>
                <h3>Browse Menu</h3>
                <p>Explore our delicious food items and find your favorites with our easy search feature.</p>
                <a href="MenuServlet" class="btn btn-primary">
                    <i class="fas fa-utensils"></i> View Menu
                </a>
            </div>
            
            <div class="menu-item">
                <div style="font-size: 3rem; color: var(--success-color); margin-bottom: 1rem;">
                    <i class="fas fa-shopping-cart"></i>
                </div>
                <h3>Place Order</h3>
                <p>Select your favorite items, customize quantities, and place your order instantly.</p>
                <a href="OrderServlet" class="btn btn-success">
                    <i class="fas fa-plus-circle"></i> Place Order
                </a>
            </div>
            
            <div class="menu-item">
                <div style="font-size: 3rem; color: var(--warning-color); margin-bottom: 1rem;">
                    <i class="fas fa-history"></i>
                </div>
                <h3>Order History</h3>
                <p>Track your previous orders and monitor the status of your current orders.</p>
                <a href="OrderServlet?action=history" class="btn btn-warning">
                    <i class="fas fa-clock"></i> View History
                </a>
            </div>
        </div>
    </div>
</body>
</html>
