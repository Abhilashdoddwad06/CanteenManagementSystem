<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.canteen.model.Menu" %>
<%@ page import="com.canteen.model.Customer" %>
<%
    if (session == null || session.getAttribute("customer") == null) {
        response.sendRedirect("login.jsp");
        return;
    }
    List<Menu> menuList = (List<Menu>) request.getAttribute("menuList");
    String searchTerm = (String) request.getAttribute("searchTerm");
    Customer customer = (Customer) session.getAttribute("customer");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Browse Menu - FoodieHub</title>
    <link rel="stylesheet" type="text/css" href="css/style.css">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <script>
        function clearSearch() {
            document.getElementById("searchInput").value = "";
            document.getElementById("searchForm").submit();
        }
        
        function validateSearch() {
            return true;
        }
        
        function filterByCategory(category) {
            const rows = document.querySelectorAll('tbody tr:not(.no-data-row)');
            let visibleCount = 0;
            
            rows.forEach(row => {
                const categoryCell = row.querySelector('.food-category');
                if (categoryCell) {
                    const itemCategory = categoryCell.textContent.trim();
                    if (category === 'all' || itemCategory === category) {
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
            document.getElementById('resultsCount').textContent = `Showing ${visibleCount} items`;
        }
    </script>
    <style>
        .menu-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 2rem;
            margin: 2rem 0;
        }
        
        .menu-card {
            background: var(--bg-primary);
            border-radius: var(--radius-xl);
            padding: 2rem;
            box-shadow: var(--shadow-lg);
            border: 1px solid var(--border-color);
            transition: var(--transition);
            text-align: center;
        }
        
        .menu-card:hover {
            transform: translateY(-5px);
            box-shadow: var(--shadow-xl);
        }
        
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
                <h1><i class="fas fa-book-open"></i> Browse Our Menu</h1>
                <p>Discover delicious food items and find your favorites</p>
            </div>
        </div>
        
        <!-- Search Section -->
        <div class="search-container slide-up">
            <form id="searchForm" action="MenuServlet" method="get" onsubmit="return validateSearch()">
                <input type="hidden" name="action" value="search">
                <div class="search-group">
                    <div class="search-input-container">
                        <input type="text" id="searchInput" name="searchTerm" 
                               placeholder="Search for delicious food items or categories..." 
                               value="<%= searchTerm != null ? searchTerm : "" %>">
                        <% if (searchTerm != null && !searchTerm.isEmpty()) { %>
                            <button type="button" class="btn-clear" onclick="clearSearch()" title="Clear search">
                                <i class="fas fa-times"></i>
                            </button>
                        <% } %>
                    </div>
                    <button type="submit" class="btn btn-primary">
                        <i class="fas fa-search"></i> Search
                    </button>
                </div>
            </form>
            <% if (searchTerm != null && !searchTerm.isEmpty()) { %>
                <div class="search-info">
                    <p><i class="fas fa-info-circle"></i> Search results for: "<strong><%= searchTerm %></strong>" 
                       (<%= menuList != null ? menuList.size() : 0 %> items found)</p>
                </div>
            <% } %>
        </div>
        
        <!-- Category Filters -->
        <div style="background: var(--bg-primary); padding: 1.5rem 2rem; border-radius: var(--radius-xl); box-shadow: var(--shadow-lg); margin-bottom: 2rem; border: 1px solid var(--border-color);">
            <div style="display: flex; justify-content: space-between; align-items: center; flex-wrap: wrap; gap: 1rem;">
                <div>
                    <h3 style="margin: 0 0 0.5rem 0; color: var(--text-primary);">
                        <i class="fas fa-filter"></i> Filter by Category
                    </h3>
                    <div style="display: flex; gap: 0.5rem; flex-wrap: wrap;">
                        <button class="filter-btn active" onclick="filterByCategory('all')">🍽️ All Items</button>
                        <button class="filter-btn" onclick="filterByCategory('Starters')">🥗 Starters</button>
                        <button class="filter-btn" onclick="filterByCategory('Main Course')">🍛 Main Course</button>
                        <button class="filter-btn" onclick="filterByCategory('Desserts')">🍰 Desserts</button>
                        <button class="filter-btn" onclick="filterByCategory('Beverages')">🥤 Beverages</button>
                    </div>
                </div>
                <div>
                    <p id="resultsCount" style="margin: 0; color: var(--text-secondary); font-weight: 600;">
                        Showing <%= menuList != null ? menuList.size() : 0 %> items
                    </p>
                </div>
            </div>
        </div>
        
        <!-- Menu Items -->
        <div class="table-container slide-up">
            <div style="padding: 2rem 2rem 1rem 2rem; border-bottom: 1px solid var(--border-color); background: var(--bg-secondary);">
                <h2 style="margin: 0; color: var(--text-primary);">
                    <i class="fas fa-utensils"></i> Available Menu Items
                </h2>
                <p style="margin: 0.5rem 0 0 0; color: var(--text-secondary);">All items are freshly prepared and ready to order</p>
            </div>
            
            <div style="overflow-x: auto;">
                <table>
                    <thead>
                        <tr style="background: linear-gradient(135deg, var(--primary-color), var(--primary-dark)); color: white;">
                            <th><i class="fas fa-hashtag"></i> ID</th>
                            <th><i class="fas fa-utensils"></i> Food Item</th>
                            <th><i class="fas fa-tags"></i> Category</th>
                            <th><i class="fas fa-rupee-sign"></i> Price</th>
                            <th><i class="fas fa-toggle-on"></i> Availability</th>
                        </tr>
                    </thead>
                    <tbody>
                        <% if (menuList != null && !menuList.isEmpty()) {
                            for (Menu menu : menuList) { %>
                                <tr>
                                    <td><strong>#<%= menu.getFoodId() %></strong></td>
                                    <td>
                                        <div style="display: flex; align-items: center; gap: 1rem;">
                                            <div style="width: 50px; height: 50px; background: linear-gradient(135deg, var(--primary-color), var(--secondary-color)); border-radius: 50%; display: flex; align-items: center; justify-content: center; color: white; font-size: 1.5rem;">
                                                <i class="fas fa-utensils"></i>
                                            </div>
                                            <div>
                                                <div class="food-name" style="font-weight: 700; color: var(--text-primary); font-size: 1.1rem;"><%= menu.getName() %></div>
                                                <div style="color: var(--text-secondary); font-size: 0.9rem;">Delicious and fresh</div>
                                            </div>
                                        </div>
                                    </td>
                                    <td>
                                        <span class="food-category" style="background: var(--bg-secondary); padding: 0.5rem 1rem; border-radius: var(--radius-lg); font-weight: 600; color: var(--primary-color);">
                                            <%= menu.getCategory() %>
                                        </span>
                                    </td>
                                    <td>
                                        <span class="food-price" style="font-weight: 800; color: var(--success-color); font-size: 1.3rem;">₹<%= menu.getPrice() %></span>
                                    </td>
                                    <td>
                                        <span class="status <%= menu.isAvailability() ? "available" : "unavailable" %>">
                                            <i class="fas fa-<%= menu.isAvailability() ? "check-circle" : "times-circle" %>"></i>
                                            <%= menu.isAvailability() ? "Available" : "Not Available" %>
                                        </span>
                                    </td>
                                </tr>
                        <%  }
                        } else { %>
                            <tr class="no-data-row">
                                <td colspan="5" class="no-data">
                                    <i class="fas fa-utensils" style="font-size: 3rem; color: var(--text-light); margin-bottom: 1rem;"></i>
                                    <% if (searchTerm != null && !searchTerm.isEmpty()) { %>
                                        <p>No menu items found matching "<%= searchTerm %>". <a href="MenuServlet">View all items</a></p>
                                    <% } else { %>
                                        <p>No menu items found</p>
                                    <% } %>
                                </td>
                            </tr>
                        <% } %>
                    </tbody>
                </table>
            </div>
        </div>
        
        <div class="form-actions">
            <a href="OrderServlet" class="btn btn-primary btn-large">
                <i class="fas fa-shopping-cart"></i> Place Order
            </a>
            <a href="OrderServlet?action=history" class="btn btn-secondary">
                <i class="fas fa-history"></i> Order History
            </a>
        </div>
    </div>
</body>
</html>
