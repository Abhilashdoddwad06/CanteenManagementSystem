<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.canteen.model.Order" %>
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
    List<Order> allOrders = (List<Order>) request.getAttribute("allOrders");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>All Orders - FoodieHub</title>
    <link rel="stylesheet" type="text/css" href="css/style.css">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <script>
        function updateOrderStatus(selectElement, orderId) {
            if (confirm('Are you sure you want to update this order status?')) {
                const form = document.createElement('form');
                form.method = 'POST';
                form.action = 'AllOrdersServlet';
                
                const orderIdInput = document.createElement('input');
                orderIdInput.type = 'hidden';
                orderIdInput.name = 'orderId';
                orderIdInput.value = orderId;
                
                const statusInput = document.createElement('input');
                statusInput.type = 'hidden';
                statusInput.name = 'status';
                statusInput.value = selectElement.value;
                
                form.appendChild(orderIdInput);
                form.appendChild(statusInput);
                document.body.appendChild(form);
                form.submit();
            } else {
                // Reset to original value if cancelled
                selectElement.selectedIndex = selectElement.getAttribute('data-original-index');
            }
        }
        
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
        
        .order-status-select {
            background: transparent;
            border: none;
            color: inherit;
            font-weight: inherit;
            cursor: pointer;
            padding: 0.25rem;
            border-radius: var(--radius-sm);
        }
        
        .order-status-select:focus {
            outline: 2px solid var(--primary-color);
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
                    <i class="fas fa-user-shield"></i> Administrator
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
                <h1><i class="fas fa-list-alt"></i> All Customer Orders</h1>
                <p>Monitor and manage all customer orders in real-time</p>
            </div>
        </div>
        
        <% if (request.getAttribute("error") != null) { %>
            <div class="alert alert-error fade-in">
                <i class="fas fa-exclamation-circle"></i>
                <%= request.getAttribute("error") %>
            </div>
        <% } %>
        
        <% if (request.getAttribute("success") != null) { %>
            <div class="alert alert-success fade-in">
                <i class="fas fa-check-circle"></i>
                <%= request.getAttribute("success") %>
            </div>
        <% } %>
        
        <!-- Order Filters -->
        <div style="background: var(--bg-primary); padding: 1.5rem 2rem; border-radius: var(--radius-xl); box-shadow: var(--shadow-lg); margin-bottom: 2rem; border: 1px solid var(--border-color);">
            <div style="display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 1rem;">
                <div>
                    <h3 style="margin: 0 0 0.5rem 0; color: var(--text-primary);">
                        <i class="fas fa-filter"></i> Filter Orders
                    </h3>
                    <div style="display: flex; gap: 0.5rem; flex-wrap: wrap;">
                        <button class="filter-btn active" onclick="filterOrders('all')">All Orders</button>
                        <button class="filter-btn" onclick="filterOrders('pending')">Pending</button>
                        <button class="filter-btn" onclick="filterOrders('delivered')">Delivered</button>
                    </div>
                </div>
                <div>
                    <p id="resultsCount" style="margin: 0; color: var(--text-secondary); font-weight: 600;">
                        Showing <%= allOrders != null ? allOrders.size() : 0 %> orders
                    </p>
                </div>
            </div>
        </div>
        
        <!-- Orders Table -->
        <div class="table-container slide-up">
            <div style="padding: 2rem 2rem 1rem 2rem; border-bottom: 1px solid var(--border-color); background: var(--bg-secondary);">
                <h2 style="margin: 0; color: var(--text-primary);">
                    <i class="fas fa-shopping-bag"></i> Order Management
                </h2>
                <p style="margin: 0.5rem 0 0 0; color: var(--text-secondary);">Track and update customer orders</p>
            </div>
            
            <div style="overflow-x: auto;">
                <table>
                    <thead>
                        <tr style="background: linear-gradient(135deg, var(--success-color), #16a34a); color: white;">
                            <th><i class="fas fa-hashtag"></i> Order ID</th>
                            <th><i class="fas fa-user"></i> Customer</th>
                            <th><i class="fas fa-utensils"></i> Food Item</th>
                            <th><i class="fas fa-tags"></i> Category</th>
                            <th><i class="fas fa-sort-numeric-up"></i> Qty</th>
                            <th><i class="fas fa-rupee-sign"></i> Price</th>
                            <th><i class="fas fa-calendar"></i> Date</th>
                            <th><i class="fas fa-info-circle"></i> Status</th>
                            <th><i class="fas fa-cogs"></i> Action</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% if (allOrders != null && !allOrders.isEmpty()) {
                            for (Order order : allOrders) { %>
                                <tr>
                                    <td><strong>#<%= order.getOrderId() %></strong></td>
                                    <td>
                                        <div style="display: flex; align-items: center; gap: 0.5rem;">
                                            <i class="fas fa-user-circle" style="color: var(--primary-color);"></i>
                                            <span style="font-weight: 600;"><%= order.getUserId() %></span>
                                        </div>
                                    </td>
                                    <td>
                                        <div style="font-weight: 600; color: var(--text-primary);"><%= order.getFoodItem() %></div>
                                    </td>
                                    <td>
                                        <span style="background: var(--bg-secondary); padding: 0.25rem 0.75rem; border-radius: var(--radius-md); font-size: 0.9rem; font-weight: 500;">
                                            <%= order.getCategory() %>
                                        </span>
                                    </td>
                                    <td style="text-align: center;">
                                        <span style="background: var(--primary-color); color: white; padding: 0.25rem 0.75rem; border-radius: var(--radius-md); font-weight: 700;">
                                            <%= order.getQuantity() %>
                                        </span>
                                    </td>
                                    <td>
                                        <span style="font-weight: 700; color: var(--success-color); font-size: 1.1rem;">₹<%= order.getPrice() %></span>
                                    </td>
                                    <td>
                                        <div style="font-size: 0.9rem; color: var(--text-secondary);">
                                            <i class="fas fa-calendar-day"></i>
                                            <%= order.getOrderDate() %>
                                        </div>
                                    </td>
                                    <td>
                                        <span class="status <%= order.getStatus().toLowerCase() %> order-status">
                                            <i class="fas fa-<%= "Delivered".equalsIgnoreCase(order.getStatus()) ? "check" : "clock" %>"></i>
                                            <%= order.getStatus() %>
                                        </span>
                                    </td>
                                    <td>
                                        <% if (!"delivered".equalsIgnoreCase(order.getStatus())) { %>
                                            <select class="order-status-select" 
                                                    onchange="updateOrderStatus(this, <%= order.getOrderId() %>)"
                                                    data-original-index="<%= "Pending".equals(order.getStatus()) ? 0 : 1 %>">
                                                <option value="Pending" <%= "Pending".equals(order.getStatus()) ? "selected" : "" %>>⏳ Pending</option>
                                                <option value="Delivered" <%= "Delivered".equals(order.getStatus()) ? "selected" : "" %>>✅ Delivered</option>
                                            </select>
                                        <% } else { %>
                                            <span style="color: var(--success-color); font-weight: 600;">
                                                <i class="fas fa-check-circle"></i> Completed
                                            </span>
                                        <% } %>
                                    </td>
                                </tr>
                        <%  }
                        } else { %>
                            <tr class="no-data-row">
                                <td colspan="9" class="no-data">
                                    <i class="fas fa-shopping-bag" style="font-size: 3rem; color: var(--text-light); margin-bottom: 1rem;"></i>
                                    <p>No orders found. Orders will appear here when customers place them.</p>
                                </td>
                            </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>
        
        <!-- Order Statistics -->
        <% if (allOrders != null && !allOrders.isEmpty()) { %>
        <div style="background: var(--bg-primary); padding: 2rem; border-radius: var(--radius-xl); box-shadow: var(--shadow-lg); margin-top: 2rem; border: 1px solid var(--border-color);">
            <h3 style="text-align: center; margin-bottom: 2rem; color: var(--text-primary);">
                <i class="fas fa-chart-pie"></i> Quick Statistics
            </h3>
            <div style="display: grid; grid-template-columns: repeat(auto-fit, minmax(200px, 1fr)); gap: 2rem;">
                <%
                    int totalOrders = allOrders.size();
                    int pendingOrders = 0;
                    int deliveredOrders = 0;
                    double totalRevenue = 0;
                    
                    for (Order order : allOrders) {
                        if ("Pending".equalsIgnoreCase(order.getStatus())) {
                            pendingOrders++;
                        } else if ("Delivered".equalsIgnoreCase(order.getStatus())) {
                            deliveredOrders++;
                        }
                        totalRevenue += order.getPrice();
                    }
                %>
                <div style="text-align: center; padding: 1.5rem; background: var(--bg-secondary); border-radius: var(--radius-lg);">
                    <div style="font-size: 2rem; color: var(--primary-color); margin-bottom: 0.5rem;">
                        <i class="fas fa-shopping-cart"></i>
                    </div>
                    <div style="font-size: 1.5rem; font-weight: 700; color: var(--text-primary);"><%= totalOrders %></div>
                    <div style="color: var(--text-secondary);">Total Orders</div>
                </div>
                <div style="text-align: center; padding: 1.5rem; background: var(--bg-secondary); border-radius: var(--radius-lg);">
                    <div style="font-size: 2rem; color: var(--warning-color); margin-bottom: 0.5rem;">
                        <i class="fas fa-clock"></i>
                    </div>
                    <div style="font-size: 1.5rem; font-weight: 700; color: var(--text-primary);"><%= pendingOrders %></div>
                    <div style="color: var(--text-secondary);">Pending Orders</div>
                </div>
                <div style="text-align: center; padding: 1.5rem; background: var(--bg-secondary); border-radius: var(--radius-lg);">
                    <div style="font-size: 2rem; color: var(--success-color); margin-bottom: 0.5rem;">
                        <i class="fas fa-check-circle"></i>
                    </div>
                    <div style="font-size: 1.5rem; font-weight: 700; color: var(--text-primary);"><%= deliveredOrders %></div>
                    <div style="color: var(--text-secondary);">Delivered Orders</div>
                </div>
                <div style="text-align: center; padding: 1.5rem; background: var(--bg-secondary); border-radius: var(--radius-lg);">
                    <div style="font-size: 2rem; color: var(--success-color); margin-bottom: 0.5rem;">
                        <i class="fas fa-rupee-sign"></i>
                    </div>
                    <div style="font-size: 1.5rem; font-weight: 700; color: var(--text-primary);">₹<%= String.format("%.2f", totalRevenue) %></div>
                    <div style="color: var(--text-secondary);">Total Revenue</div>
                </div>
            </div>
        </div>
        <% } %>
    </div>
</body>
</html>
