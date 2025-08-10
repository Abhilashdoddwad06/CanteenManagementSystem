<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.canteen.model.Order" %>
<%@ page import="com.canteen.model.Customer" %>
<%
    if (session == null || session.getAttribute("customer") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    List<Order> orderHistory = (List<Order>) request.getAttribute("orderHistory");
    Customer customer = (Customer) session.getAttribute("customer");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Order History - FoodieHub</title>
    <link rel="stylesheet" type="text/css" href="css/style.css">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <script>
        function filterOrders(status) {
            const rows = document.querySelectorAll('tbody tr:not(.no-data-row)');
            let visibleCount = 0;
            
            rows.forEach(row => {
                const statusCell = row.querySelector('.order-status');
                if (statusCell) {
                    const orderStatus = statusCell.textContent.trim().toLowerCase();
                    if (status === 'all' || orderStatus === status.toLowerCase()) {
                        row.style.display = '';
                        visibleCount++;
                    } else {
                        row.style.display = 'none';
                    }
                }
            });
            
            // Update active filter button
            document.querySelectorAll('.filter-btn').forEach(btn => btn.classList.remove('active'));
            event.target.classList.add('active');
            
            // Update results count
            document.getElementById('resultsCount').textContent = `Showing ${visibleCount} orders`;
        }
    </script>
    <style>
        .filter-btn {
            background: var(--bg-primary);
            border: 2px solid var(--border-color);
            color: var(--text-primary);
            padding: 0.5rem 1rem;
            border-radius: var(--radius-lg);
            cursor: pointer;
            transition: var(--transition);
            font-weight: 600;
        }
        
        .filter-btn:hover, .filter-btn.active {
            background: var(--primary-color);
            color: white;
            border-color: var(--primary-color);
        }
    </style>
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
                <a href="DashboardServlet" class="btn btn-outline">
                    <i class="fas fa-tachometer-alt"></i> Dashboard
                </a>
                <a href="logout.jsp" class="btn btn-secondary">
                    <i class="fas fa-sign-out-alt"></i> Logout
                </a>
            </div>
        </div>
    </nav>

    <div class="container" style="margin-top: 120px;">
        <div class="page-header fade-in">
            <div>
                <h1><i class="fas fa-history"></i> Your Order History</h1>
                <p>Track your previous orders and their current status</p>
            </div>
        </div>
        
        <!-- Order Filters -->
        <div style="background: var(--bg-primary); padding: 1.5rem 2rem; border-radius: var(--radius-xl); box-shadow: var(--shadow-lg); margin-bottom: 2rem; border: 1px solid var(--border-color);">
            <div style="display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 1rem;">
                <div>
                    <h3 style="margin: 0 0 0.5rem 0; color: var(--text-primary);">
                        <i class="fas fa-filter"></i> Filter Orders
                    </h3>
                    <div style="display: flex; gap: 0.5rem; flex-wrap: wrap;">
                        <button class="filter-btn active" onclick="filterOrders('all')">All Orders</button>
                        <button class="filter-btn" onclick="filterOrders('pending')">⏳ Pending</button>
                        <button class="filter-btn" onclick="filterOrders('delivered')">✅ Delivered</button>
                    </div>
                </div>
                <div>
                    <p id="resultsCount" style="margin: 0; color: var(--text-secondary); font-weight: 600;">
                        Showing <%= orderHistory != null ? orderHistory.size() : 0 %> orders
                    </p>
                </div>
            </div>
        </div>
        
        <!-- Order History Table -->
        <div class="table-container slide-up">
            <div style="padding: 2rem 2rem 1rem 2rem; border-bottom: 1px solid var(--border-color); background: var(--bg-secondary);">
                <h2 style="margin: 0; color: var(--text-primary);">
                    <i class="fas fa-list-alt"></i> Your Order History
                </h2>
                <p style="margin: 0.5rem 0 0 0; color: var(--text-secondary);">Track your orders and their current status</p>
            </div>
            
            <div style="overflow-x: auto;">
                <table>
                    <thead>
                        <tr style="background: linear-gradient(135deg, var(--primary-color), var(--primary-dark)); color: white;">
                            <th><i class="fas fa-hashtag"></i> Order ID</th>
                            <th><i class="fas fa-calendar"></i> Date</th>
                            <th><i class="fas fa-utensils"></i> Food Item</th>
                            <th><i class="fas fa-tags"></i> Category</th>
                            <th><i class="fas fa-sort-numeric-up"></i> Qty</th>
                            <th><i class="fas fa-rupee-sign"></i> Amount</th>
                            <th><i class="fas fa-info-circle"></i> Status</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% if (orderHistory != null && !orderHistory.isEmpty()) {
                            for (Order order : orderHistory) { %>
                                <tr>
                                    <td><strong>#<%= order.getOrderId() %></strong></td>
                                    <td>
                                        <div style="display: flex; align-items: center; gap: 0.5rem;">
                                            <i class="fas fa-calendar-day" style="color: var(--primary-color);"></i>
                                            <span style="font-weight: 500;"><%= order.getOrderDate() %></span>
                                        </div>
                                    </td>
                                    <td>
                                        <div style="display: flex; align-items: center; gap: 1rem;">
                                            <div style="width: 40px; height: 40px; background: linear-gradient(135deg, var(--success-color), #16a34a); border-radius: 50%; display: flex; align-items: center; justify-content: center; color: white; font-size: 1rem;">
                                                <i class="fas fa-utensils"></i>
                                            </div>
                                            <div>
                                                <div style="font-weight: 700; color: var(--text-primary);"><%= order.getFoodItem() %></div>
                                                <div style="color: var(--text-secondary); font-size: 0.9rem;">Delicious food item</div>
                                            </div>
                                        </div>
                                    </td>
                                    <td>
                                        <span style="background: var(--bg-secondary); padding: 0.5rem 1rem; border-radius: var(--radius-lg); font-weight: 600; color: var(--primary-color);">
                                            <%= order.getCategory() %>
                                        </span>
                                    </td>
                                    <td style="text-align: center;">
                                        <span style="background: var(--primary-color); color: white; padding: 0.5rem 0.75rem; border-radius: var(--radius-lg); font-weight: 700; font-size: 1.1rem;">
                                            <%= order.getQuantity() %>
                                        </span>
                                    </td>
                                    <td>
                                        <span style="font-weight: 800; color: var(--success-color); font-size: 1.3rem;">₹<%= order.getPrice() %></span>
                                    </td>
                                    <td>
                                        <span class="status <%= order.getStatus().toLowerCase() %> order-status">
                                            <i class="fas fa-<%= "Delivered".equalsIgnoreCase(order.getStatus()) ? "check-circle" : "clock" %>"></i>
                                            <%= order.getStatus() %>
                                        </span>
                                    </td>
                                </tr>
                        <%  }
                        } else { %>
                            <tr class="no-data-row">
                                <td colspan="7" class="no-data">
                                    <i class="fas fa-shopping-bag" style="font-size: 3rem; color: var(--text-light); margin-bottom: 1rem;"></i>
                                    <p>No orders found. <a href="OrderServlet">Place your first order</a> to get started!</p>
                                </td>
                            </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>
        
        <!-- Order Statistics -->
        <% if (orderHistory != null && !orderHistory.isEmpty()) { %>
        <div style="background: var(--bg-primary); padding: 2rem; border-radius: var(--radius-xl); box-shadow: var(--shadow-lg); margin-top: 2rem; border: 1px solid var(--border-color);">
            <h3 style="text-align: center; margin-bottom: 2rem; color: var(--text-primary);">
                <i class="fas fa-chart-bar"></i> Your Order Statistics
            </h3>
            <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 2rem;">
                <%
                    int totalOrders = orderHistory.size();
                    int pendingOrders = 0;
                    int deliveredOrders = 0;
                    double totalSpent = 0;
                    
                    for (Order order : orderHistory) {
                        if ("Pending".equalsIgnoreCase(order.getStatus())) {
                            pendingOrders++;
                        } else if ("Delivered".equalsIgnoreCase(order.getStatus())) {
                            deliveredOrders++;
                        }
                        totalSpent += order.getPrice();
                    }
                %>
                <div style="text-align: center; padding: 2rem; background: var(--bg-secondary); border-radius: var(--radius-lg);">
                    <div style="font-size: 2.5rem; color: var(--primary-color); margin-bottom: 1rem;">
                        <i class="fas fa-shopping-cart"></i>
                    </div>
                    <div style="font-size: 2rem; font-weight: 700; color: var(--text-primary); margin-bottom: 0.5rem;"><%= totalOrders %></div>
                    <div style="color: var(--text-secondary); font-weight: 600;">Total Orders</div>
                </div>
                <div style="text-align: center; padding: 2rem; background: var(--bg-secondary); border-radius: var(--radius-lg);">
                    <div style="font-size: 2.5rem; color: var(--warning-color); margin-bottom: 1rem;">
                        <i class="fas fa-clock"></i>
                    </div>
                    <div style="font-size: 2rem; font-weight: 700; color: var(--text-primary); margin-bottom: 0.5rem;"><%= pendingOrders %></div>
                    <div style="color: var(--text-secondary); font-weight: 600;">Pending Orders</div>
                </div>
                <div style="text-align: center; padding: 2rem; background: var(--bg-secondary); border-radius: var(--radius-lg);">
                    <div style="font-size: 2.5rem; color: var(--success-color); margin-bottom: 1rem;">
                        <i class="fas fa-check-circle"></i>
                    </div>
                    <div style="font-size: 2rem; font-weight: 700; color: var(--text-primary); margin-bottom: 0.5rem;"><%= deliveredOrders %></div>
                    <div style="color: var(--text-secondary); font-weight: 600;">Delivered Orders</div>
                </div>
                <div style="text-align: center; padding: 2rem; background: var(--bg-secondary); border-radius: var(--radius-lg);">
                    <div style="font-size: 2.5rem; color: var(--success-color); margin-bottom: 1rem;">
                        <i class="fas fa-rupee-sign"></i>
                    </div>
                    <div style="font-size: 2rem; font-weight: 700; color: var(--text-primary); margin-bottom: 0.5rem;">₹<%= String.format("%.0f", totalSpent) %></div>
                    <div style="color: var(--text-secondary); font-weight: 600;">Total Spent</div>
                </div>
            </div>
        </div>
        <% } %>
        
        <div class="form-actions">
            <a href="OrderServlet" class="btn btn-primary btn-large">
                <i class="fas fa-plus-circle"></i> Place New Order
            </a>
            <a href="MenuServlet" class="btn btn-secondary">
                <i class="fas fa-book-open"></i> Browse Menu
            </a>
        </div>
    </div>
</body>
</html>
