<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="com.canteen.model.Customer" %>
<%
    if (session == null || session.getAttribute("customer") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    Boolean isAdmin = (Boolean) session.getAttribute("isAdmin");
    if (isAdmin == null || !isAdmin) {
        response.sendRedirect("DashboardServlet");
        return;
    }
    Customer customer = (Customer) session.getAttribute("customer");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Admin Dashboard - FoodieHub</title>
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
                    <i class="fas fa-user-shield"></i> Administrator
                </span>
                <a href="logout.jsp" class="btn btn-outline">
                    <i class="fas fa-sign-out-alt"></i> Logout
                </a>
            </div>
        </div>
    </nav>

    <div class="container" style="margin-top: 120px;">
        <div class="dashboard-header fade-in" style="background: linear-gradient(135deg, var(--danger-color), #dc2626);">
            <div>
                <h1><i class="fas fa-cogs"></i> Admin Dashboard</h1>
                <p>Welcome to the control center! Manage your canteen efficiently and effectively.</p>
            </div>
        </div>
        
        <div class="dashboard-menu slide-up">
            <div class="menu-item">
                <div style="font-size: 3rem; color: var(--primary-color); margin-bottom: 1rem;">
                    <i class="fas fa-edit"></i>
                </div>
                <h3>Manage Menu</h3>
                <p>Add new food items, update prices, manage categories, and control availability of menu items.</p>
                <a href="ManageMenuServlet" class="btn btn-primary">
                    <i class="fas fa-utensils"></i> Manage Menu
                </a>
            </div>
            
            <div class="menu-item">
                <div style="font-size: 3rem; color: var(--success-color); margin-bottom: 1rem;">
                    <i class="fas fa-list-alt"></i>
                </div>
                <h3>View All Orders</h3>
                <p>Monitor all customer orders, track order status, and update delivery information in real-time.</p>
                <a href="AllOrdersServlet" class="btn btn-success">
                    <i class="fas fa-eye"></i> View Orders
                </a>
            </div>
        </div>
        
        <!-- Quick Stats Section -->
        <div style="background: var(--bg-primary); padding: 2rem; border-radius: var(--radius-xl); box-shadow: var(--shadow-lg); margin-top: 2rem; border: 1px solid var(--border-color);">
            <h3 style="text-align: center; margin-bottom: 2rem; color: var(--text-primary);">
                <i class="fas fa-chart-bar"></i> Quick Overview
            </h3>
            <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 2rem;">
                <div style="text-align: center; padding: 1.5rem; background: var(--bg-secondary); border-radius: var(--radius-lg);">
                    <div style="font-size: 2rem; color: var(--primary-color); margin-bottom: 0.5rem;">
                        <i class="fas fa-utensils"></i>
                    </div>
                    <div style="font-size: 1.5rem; font-weight: 700; color: var(--text-primary);">Menu Items</div>
                    <div style="color: var(--text-secondary);">Manage Food Items</div>
                </div>
                <div style="text-align: center; padding: 1.5rem; background: var(--bg-secondary); border-radius: var(--radius-lg);">
                    <div style="font-size: 2rem; color: var(--success-color); margin-bottom: 0.5rem;">
                        <i class="fas fa-shopping-bag"></i>
                    </div>
                    <div style="font-size: 1.5rem; font-weight: 700; color: var(--text-primary);">Orders</div>
                    <div style="color: var(--text-secondary);">Customer Orders</div>
                </div>
                <div style="text-align: center; padding: 1.5rem; background: var(--bg-secondary); border-radius: var(--radius-lg);">
                    <div style="font-size: 2rem; color: var(--warning-color); margin-bottom: 0.5rem;">
                        <i class="fas fa-users"></i>
                    </div>
                    <div style="font-size: 1.5rem; font-weight: 700; color: var(--text-primary);">Customers</div>
                    <div style="color: var(--text-secondary);">Active Users</div>
                </div>
            </div>
        </div>
    </div>
</body>
</html>
