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
    Customer customer = (Customer) session.getAttribute("customer");
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Place Order - FoodieHub</title>
    <link rel="stylesheet" type="text/css" href="css/style.css">
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css" rel="stylesheet">
    <script>
        function validateForm() {
            let selectedItems = document.querySelectorAll('input[name="foodIds"]:checked');
            
            if (selectedItems.length === 0) {
                alert("Please select at least one food item!");
                return false;
            }
            
            let hasValidQuantity = false;
            selectedItems.forEach(function(checkbox) {
                let row = checkbox.closest('tr');
                let quantityInput = row.querySelector('input[type="number"]');
                let quantity = parseInt(quantityInput.value) || 0;
                
                if (quantity > 0) {
                    hasValidQuantity = true;
                }
            });
            
            if (!hasValidQuantity) {
                alert("Please enter valid quantities for selected items!");
                return false;
            }
            
            return true;
        }
        
        function updateItemTotal(checkbox) {
            let row = checkbox.closest('tr');
            let quantityInput = row.querySelector('input[type="number"]');
            let totalCell = row.querySelector('.item-total');
            let price = parseFloat(checkbox.getAttribute('data-price'));
            
            if (checkbox.checked) {
                let quantity = parseInt(quantityInput.value) || 1;
                if (quantity < 1) {
                    quantityInput.value = 1;
                    quantity = 1;
                }
                let total = price * quantity;
                totalCell.innerHTML = `<span style="color: var(--success-color); font-weight: 700;">₹${total.toFixed(2)}</span>`;
                quantityInput.disabled = false;
                row.style.background = 'var(--bg-secondary)';
            } else {
                totalCell.innerHTML = '<span style="color: var(--text-light);">₹0.00</span>';
                quantityInput.disabled = true;
                quantityInput.value = 1;
                row.style.background = '';
            }
            
            updateGrandTotal();
        }
        
        function updateQuantity(quantityInput) {
            let row = quantityInput.closest('tr');
            let checkbox = row.querySelector('input[type="checkbox"]');
            
            if (checkbox.checked) {
                let quantity = parseInt(quantityInput.value) || 1;
                if (quantity < 1) {
                    quantityInput.value = 1;
                    quantity = 1;
                }
                
                let price = parseFloat(checkbox.getAttribute('data-price'));
                let total = price * quantity;
                let totalCell = row.querySelector('.item-total');
                totalCell.innerHTML = `<span style="color: var(--success-color); font-weight: 700;">₹${total.toFixed(2)}</span>`;
                
                updateGrandTotal();
            }
        }
        
        function updateGrandTotal() {
            let grandTotal = 0;
            let selectedCount = 0;
            
            let checkboxes = document.querySelectorAll('input[name="foodIds"]:checked');
            checkboxes.forEach(function(checkbox) {
                let row = checkbox.closest('tr');
                let quantityInput = row.querySelector('input[type="number"]');
                let quantity = parseInt(quantityInput.value) || 1;
                let price = parseFloat(checkbox.getAttribute('data-price'));
                
                grandTotal += price * quantity;
                selectedCount++;
            });
            
            let grandTotalElement = document.getElementById('grandTotal');
            let selectedItemsElement = document.getElementById('selectedItems');
            
            if (grandTotalElement) {
                grandTotalElement.textContent = grandTotal.toFixed(2);
            }
            
            if (selectedItemsElement) {
                selectedItemsElement.textContent = selectedCount;
            }
            
            let orderSummary = document.querySelector('.order-summary');
            if (selectedCount > 0) {
                orderSummary.style.display = 'block';
                orderSummary.classList.add('fade-in');
            } else {
                orderSummary.style.display = 'none';
            }
        }
        
        document.addEventListener('DOMContentLoaded', function() {
            let quantityInputs = document.querySelectorAll('input[type="number"]');
            quantityInputs.forEach(function(input) {
                input.disabled = true;
            });
            
            let orderSummary = document.querySelector('.order-summary');
            if (orderSummary) {
                orderSummary.style.display = 'none';
            }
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
                <h1><i class="fas fa-shopping-cart"></i> Place Your Order</h1>
                <p>Select your favorite items and quantities to create your perfect meal</p>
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
        
        <form action="OrderServlet" method="post" onsubmit="return validateForm()">
            <!-- Order Items Table -->
            <div class="order-table slide-up">
                <div style="padding: 2rem 2rem 1rem 2rem; border-bottom: 1px solid var(--border-color); background: var(--bg-secondary);">
                    <h2 style="margin: 0; color: var(--text-primary);">
                        <i class="fas fa-list"></i> Select Your Items
                    </h2>
                    <p style="margin: 0.5rem 0 0 0; color: var(--text-secondary);">Choose items and quantities for your order</p>
                </div>
                
                <div style="overflow-x: auto;">
                    <table>
                        <thead>
                            <tr style="background: linear-gradient(135deg, var(--success-color), #16a34a); color: white;">
                                <th style="text-align: center;"><i class="fas fa-check"></i> Select</th>
                                <th><i class="fas fa-utensils"></i> Food Item</th>
                                <th><i class="fas fa-tags"></i> Category</th>
                                <th><i class="fas fa-rupee-sign"></i> Price</th>
                                <th><i class="fas fa-sort-numeric-up"></i> Quantity</th>
                                <th><i class="fas fa-calculator"></i> Total</th>
                            </tr>
                        </thead>
                        <tbody>
                            <% if (menuList != null && !menuList.isEmpty()) {
                                for (Menu menu : menuList) { %>
                                    <tr style="transition: var(--transition);">
                                        <td style="text-align: center;">
                                            <label class="checkbox-container-order">
                                                <input type="checkbox" name="foodIds" value="<%= menu.getFoodId() %>" 
                                                       data-price="<%= menu.getPrice() %>"
                                                       onchange="updateItemTotal(this)"
                                                       style="width: 22px; height: 22px; accent-color: var(--success-color); cursor: pointer;">
                                            </label>
                                        </td>
                                        <td>
                                            <div style="display: flex; align-items: center; gap: 1rem;">
                                                <div style="width: 50px; height: 50px; background: linear-gradient(135deg, var(--primary-color), var(--secondary-color)); border-radius: 50%; display: flex; align-items: center; justify-content: center; color: white; font-size: 1.2rem;">
                                                    <i class="fas fa-utensils"></i>
                                                </div>
                                                <div>
                                                    <div class="food-name" style="font-weight: 700; color: var(--text-primary); font-size: 1.1rem;"><%= menu.getName() %></div>
                                                    <div style="color: var(--text-secondary); font-size: 0.9rem;">Fresh and delicious</div>
                                                </div>
                                            </div>
                                        </td>
                                        <td>
                                            <span class="food-category" style="background: var(--bg-secondary); padding: 0.5rem 1rem; border-radius: var(--radius-lg); font-weight: 600; color: var(--primary-color);">
                                                <%= menu.getCategory() %>
                                            </span>
                                        </td>
                                        <td>
                                            <span class="food-price" style="font-weight: 800; color: var(--success-color); font-size: 1.2rem;">₹<%= menu.getPrice() %></span>
                                        </td>
                                        <td>
                                            <input type="number" name="quantity_<%= menu.getFoodId() %>" 
                                                   min="1" max="10" value="1" 
                                                   onchange="updateQuantity(this)"
                                                   class="quantity-input"
                                                   style="width: 80px; padding: 0.75rem; border: 2px solid var(--border-color); border-radius: var(--radius-lg); text-align: center; font-weight: 700; background: var(--bg-primary);">
                                        </td>
                                        <td class="item-total" style="font-size: 1.1rem;">
                                            <span style="color: var(--text-light);">₹0.00</span>
                                        </td>
                                    </tr>
                            <%  }
                            } else { %>
                                <tr>
                                    <td colspan="6" class="no-data">
                                        <i class="fas fa-utensils" style="font-size: 3rem; color: var(--text-light); margin-bottom: 1rem;"></i>
                                        <p>No menu items available for ordering</p>
                                    </td>
                                </tr>
                            <% } %>
                        </tbody>
                    </table>
                </div>
            </div>
            
            <!-- Order Summary -->
            <div class="order-summary">
                <div class="summary-header">
                    <h3><i class="fas fa-receipt"></i> Order Summary</h3>
                </div>
                <div class="summary-details">
                    <div class="summary-row">
                        <span class="summary-label">
                            <i class="fas fa-shopping-bag"></i> Selected Items:
                        </span>
                        <span class="summary-value" id="selectedItems">0</span>
                    </div>
                    <div class="summary-row" style="font-size: 1.3rem; padding: 1.5rem 0; background: rgba(255, 255, 255, 0.1); margin: 1rem 0; border-radius: var(--radius-lg);">
                        <span class="summary-label">
                            <strong><i class="fas fa-rupee-sign"></i> Total Amount:</strong>
                        </span>
                        <span class="summary-value">
                            <strong>₹<span id="grandTotal">0.00</span></strong>
                        </span>
                    </div>
                </div>
            </div>
            
            <div class="form-actions">
                <button type="submit" class="btn btn-primary btn-large">
                    <i class="fas fa-credit-card"></i> Place Order Now
                </button>
                <a href="MenuServlet" class="btn btn-secondary">
                    <i class="fas fa-book-open"></i> Browse Menu
                </a>
                <a href="OrderServlet?action=history" class="btn btn-outline">
                    <i class="fas fa-history"></i> Order History
                </a>
            </div>
        </form>
    </div>
</body>
</html>
