<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.canteen.model.Menu" %>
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
    List<Menu> menuList = (List<Menu>) request.getAttribute("menuList");
    Menu editMenu = (Menu) request.getAttribute("editMenu");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Manage Menu - FoodieHub</title>
    <link rel="stylesheet" type="text/css" href="css/style.css">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <script>
        const minPrices = {
            "Starters": 30,
            "Main Course": 40,
            "Desserts": 30,
            "Beverages": 20
        };
        
        // Store existing menu item names for duplicate checking
        const existingMenuNames = [
            <% if (menuList != null) {
                for (int i = 0; i < menuList.size(); i++) {
                    Menu menu = menuList.get(i);
                    // Exclude current item being edited
                    if (editMenu == null || menu.getFoodId() != editMenu.getFoodId()) {
            %>
                "<%= menu.getName().toLowerCase().replace("\"", "\\\"") %>"<%= i < menuList.size() - 1 ? "," : "" %>
            <%  }
                }
            } %>
        ];
        
        function validateMenuForm() {
            let name = document.getElementById("name").value.trim();
            let category = document.getElementById("category").value.trim();
            let price = document.getElementById("price").value.trim();
            
            if (!name || !category || !price) {
                alert("Name, Category and Price are required!");
                return false;
            }
            
            if (name.toLowerCase().includes("null")) {
                alert("Menu item name cannot contain the word 'null'!");
                return false;
            }
            
            // Check for duplicate menu item name (case insensitive)
            if (existingMenuNames.includes(name.toLowerCase())) {
                alert("Menu item with this name already exists! Please choose a different name.");
                return false;
            }
            
            let priceValue = parseFloat(price);
            if (isNaN(priceValue) || priceValue <= 0) {
                alert("Please enter a valid price greater than 0!");
                return false;
            }
            
            let minPrice = minPrices[category] || 10;
            if (priceValue < minPrice) {
                alert(`Minimum price for ${category} is ₹${minPrice}!`);
                return false;
            }
            
            return true;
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
                } else if (existingMenuNames.includes(name.toLowerCase())) {
                    nameError.textContent = "Menu item with this name already exists";
                    nameError.style.color = "var(--danger-color)";
                } else {
                    nameError.textContent = "✓ Valid name";
                    nameError.style.color = "var(--success-color)";
                }
            } else {
                nameError.textContent = "";
            }
        }
        
        function validatePrice() {
            let price = document.getElementById("price").value.trim();
            let category = document.getElementById("category").value.trim();
            let priceError = document.getElementById("priceError");
            
            if (price && category) {
                let priceValue = parseFloat(price);
                let minPrice = minPrices[category] || 10;
                
                if (isNaN(priceValue) || priceValue <= 0) {
                    priceError.textContent = "Price must be greater than 0";
                    priceError.style.color = "var(--danger-color)";
                } else if (priceValue < minPrice) {
                    priceError.textContent = `Minimum price for ${category} is ₹${minPrice}`;
                    priceError.style.color = "var(--danger-color)";
                } else {
                    priceError.textContent = "✓ Valid price";
                    priceError.style.color = "var(--success-color)";
                }
            } else {
                priceError.textContent = "";
            }
        }
        
        function onCategoryChange() {
            validatePrice();
        }
        
        function selectAll() {
            let checkboxes = document.querySelectorAll('input[name="selectedItems"]');
            let selectAllCheckbox = document.getElementById("selectAll");
            
            checkboxes.forEach(function(checkbox) {
                checkbox.checked = selectAllCheckbox.checked;
            });
            
            updateDeleteButton();
        }
        
        function updateDeleteButton() {
            let checkboxes = document.querySelectorAll('input[name="selectedItems"]:checked');
            let deleteButton = document.getElementById("bulkDeleteBtn");
            
            if (checkboxes.length > 0) {
                deleteButton.style.display = "inline-flex";
                deleteButton.innerHTML = `<i class="fas fa-trash"></i> Delete Selected (${checkboxes.length})`;
            } else {
                deleteButton.style.display = "none";
            }
        }
        
        function bulkDelete() {
            let checkboxes = document.querySelectorAll('input[name="selectedItems"]:checked');
            
            if (checkboxes.length === 0) {
                alert("Please select items to delete!");
                return false;
            }
            
            let confirmMsg = "Are you sure you want to delete " + checkboxes.length + " selected item(s)?";
            return confirm(confirmMsg);
        }
        
        document.addEventListener('DOMContentLoaded', function() {
            let checkboxes = document.querySelectorAll('input[name="selectedItems"]');
            checkboxes.forEach(function(checkbox) {
                checkbox.addEventListener('change', updateDeleteButton);
            });
            
            updateDeleteButton();
        });
    </script>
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
                <h1><i class="fas fa-edit"></i> Manage Menu</h1>
                <p>Add, edit, and manage your canteen menu items efficiently</p>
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
        
        <!-- Add/Edit Menu Item Form -->
        <div class="form-container slide-up" style="max-width: 800px;">
            <div style="text-align: center; margin-bottom: 2rem;">
                <i class="fas fa-<%= editMenu != null ? "edit" : "plus-circle" %>" style="font-size: 3rem; color: var(--primary-color); margin-bottom: 1rem;"></i>
                <h2><%= editMenu != null ? "Edit Menu Item" : "Add New Menu Item" %></h2>
                <p style="color: var(--text-secondary);">
                    <%= editMenu != null ? "Update the menu item details below" : "Fill in the details to add a new menu item" %>
                </p>
            </div>
            
            <form action="ManageMenuServlet" method="post" onsubmit="return validateMenuForm()">
                <input type="hidden" name="action" value="<%= editMenu != null ? "update" : "add" %>">
                <% if (editMenu != null) { %>
                    <input type="hidden" name="foodId" value="<%= editMenu.getFoodId() %>">
                <% } %>
                
                <div class="form-group">
                    <label for="name">
                        <i class="fas fa-utensils"></i> Menu Item Name *
                    </label>
                    <input type="text" id="name" name="name" required
                           value="<%= editMenu != null ? editMenu.getName() : (request.getAttribute("formName") != null ? request.getAttribute("formName") : "") %>"
                           placeholder="Enter delicious food item name" onblur="validateName()">
                    <small id="nameError" class="validation-message"></small>
                </div>
                
                <div class="form-group">
                    <label for="category">
                        <i class="fas fa-tags"></i> Category *
                    </label>
                    <select id="category" name="category" required onchange="onCategoryChange()">
                        <option value="">Select Category</option>
                        <%
                            String selectedCategory = editMenu != null ? editMenu.getCategory() : (request.getAttribute("formCategory") != null ? (String) request.getAttribute("formCategory") : "");
                        %>
                        <option value="Starters" <%= "Starters".equals(selectedCategory) ? "selected" : "" %>>🥗 Starters (Min: ₹30)</option>
                        <option value="Main Course" <%= "Main Course".equals(selectedCategory) ? "selected" : "" %>>🍽️ Main Course (Min: ₹40)</option>
                        <option value="Desserts" <%= "Desserts".equals(selectedCategory) ? "selected" : "" %>>🍰 Desserts (Min: ₹30)</option>
                        <option value="Beverages" <%= "Beverages".equals(selectedCategory) ? "selected" : "" %>>🥤 Beverages (Min: ₹20)</option>
                    </select>
                </div>
                
                <div class="form-group">
                    <label for="price">
                        <i class="fas fa-rupee-sign"></i> Price (₹) *
                    </label>
                    <input type="number" id="price" name="price" step="0.01" min="0.01" required
                           value="<%= editMenu != null ? editMenu.getPrice() : (request.getAttribute("formPrice") != null ? request.getAttribute("formPrice") : "") %>"
                           placeholder="Enter price" onblur="validatePrice()">
                    <small id="priceError" class="validation-message"></small>
                </div>
                
                <div class="form-group">
                    <label class="checkbox-container" style="display: flex; align-items: center; gap: 1rem; padding: 1rem; background: var(--bg-secondary); border-radius: var(--radius-lg); border: 1px solid var(--border-color);">
                        <input type="checkbox" name="availability" 
                               <%= (editMenu != null && editMenu.isAvailability()) || "on".equals(request.getAttribute("formAvailability")) ? "checked" : "" %>
                               style="width: 20px; height: 20px; accent-color: var(--success-color);">
                        <div style="display: flex; align-items: center; gap: 0.5rem;">
                            <i class="fas fa-check-circle" style="color: var(--success-color);"></i>
                            <span style="font-weight: 600; color: var(--text-primary);">Available for Ordering</span>
                        </div>
                    </label>
                </div>
                
                <div class="form-actions">
                    <button type="submit" class="btn btn-primary btn-large">
                        <i class="fas fa-<%= editMenu != null ? "save" : "plus" %>"></i>
                        <%= editMenu != null ? "Update Menu Item" : "Add Menu Item" %>
                    </button>
                    <% if (editMenu != null) { %>
                        <a href="ManageMenuServlet" class="btn btn-secondary">
                            <i class="fas fa-times"></i> Cancel Edit
                        </a>
                    <% } %>
                </div>
            </form>
        </div>
        
        <!-- Current Menu Items -->
        <div class="table-container slide-up" style="margin-top: 3rem;">
            <div style="padding: 2rem 2rem 1rem 2rem; border-bottom: 1px solid var(--border-color); display: flex; justify-content: space-between; align-items: center; background: var(--bg-secondary);">
                <div>
                    <h2 style="margin: 0; color: var(--text-primary);">
                        <i class="fas fa-list"></i> Current Menu Items
                    </h2>
                    <p style="margin: 0.5rem 0 0 0; color: var(--text-secondary);">Manage your existing menu items</p>
                </div>
                <button id="bulkDeleteBtn" class="btn btn-danger" style="display: none;" 
                        onclick="if(bulkDelete()) document.getElementById('bulkDeleteForm').submit();">
                    <i class="fas fa-trash"></i> Delete Selected
                </button>
            </div>
            
            <form id="bulkDeleteForm" action="ManageMenuServlet" method="post">
                <input type="hidden" name="action" value="bulkDelete">
                
                <div style="overflow-x: auto;">
                    <table>
                        <thead>
                            <tr style="background: linear-gradient(135deg, var(--primary-color), var(--primary-dark)); color: white;">
                                <th style="text-align: center;">
                                    <label class="checkbox-container">
                                        <input type="checkbox" id="selectAll" onchange="selectAll()" 
                                               style="width: 18px; height: 18px; accent-color: white;">
                                    </label>
                                </th>
                                <th><i class="fas fa-hashtag"></i> ID</th>
                                <th><i class="fas fa-utensils"></i> Name</th>
                                <th><i class="fas fa-tags"></i> Category</th>
                                <th><i class="fas fa-rupee-sign"></i> Price</th>
                                <th><i class="fas fa-toggle-on"></i> Available</th>
                                <th><i class="fas fa-cogs"></i> Actions</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% if (menuList != null && !menuList.isEmpty()) {
                                for (Menu menu : menuList) { %>
                                    <tr>
                                        <td style="text-align: center;">
                                            <label class="checkbox-container">
                                                <input type="checkbox" name="selectedItems" value="<%= menu.getFoodId() %>" 
                                                       onchange="updateDeleteButton()" style="width: 16px; height: 16px; accent-color: var(--primary-color);">
                                            </label>
                                        </td>
                                        <td><strong><%= menu.getFoodId() %></strong></td>
                                        <td>
                                            <div style="font-weight: 600; color: var(--text-primary);"><%= menu.getName() %></div>
                                        </td>
                                        <td>
                                            <span style="background: var(--bg-secondary); padding: 0.25rem 0.75rem; border-radius: var(--radius-md); font-size: 0.9rem; font-weight: 500;">
                                                <%= menu.getCategory() %>
                                            </span>
                                        </td>
                                        <td>
                                            <span style="font-weight: 700; color: var(--success-color); font-size: 1.1rem;">₹<%= menu.getPrice() %></span>
                                        </td>
                                        <td>
                                            <span class="status <%= menu.isAvailability() ? "available" : "unavailable" %>">
                                                <i class="fas fa-<%= menu.isAvailability() ? "check" : "times" %>"></i>
                                                <%= menu.isAvailability() ? "Yes" : "No" %>
                                            </span>
                                        </td>
                                        <td>
                                            <div style="display: flex; gap: 0.5rem;">
                                                <a href="ManageMenuServlet?action=edit&foodId=<%= menu.getFoodId() %>" 
                                                   class="btn btn-small" style="background: var(--success-color); color: white;">
                                                    <i class="fas fa-edit"></i> Edit
                                                </a>
                                                <a href="ManageMenuServlet?action=delete&foodId=<%= menu.getFoodId() %>" 
                                                   class="btn btn-small btn-danger" 
                                                   onclick="return confirm('Are you sure you want to delete this item?')">
                                                    <i class="fas fa-trash"></i> Delete
                                                </a>
                                            </div>
                                        </td>
                                    </tr>
                            <%  }
                            } else { %>
                                <tr>
                                    <td colspan="7" class="no-data">
                                        <i class="fas fa-utensils" style="font-size: 3rem; color: var(--text-light); margin-bottom: 1rem;"></i>
                                        <p>No menu items found. <a href="#" onclick="document.getElementById('name').focus()">Add your first item</a></p>
                                    </td>
                                </tr>
                            <% } %>
                        </tbody>
                    </table>
                </div>
            </form>
        </div>
    </div>
</body>
</html>
