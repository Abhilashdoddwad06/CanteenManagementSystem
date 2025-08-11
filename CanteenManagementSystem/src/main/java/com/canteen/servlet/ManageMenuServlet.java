package com.canteen.servlet;

import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.canteen.dao.MenuDAO;
import com.canteen.model.Menu;

@WebServlet("/ManageMenuServlet")
public class ManageMenuServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private MenuDAO menuDAO;
    
    public void init() {
        menuDAO = new MenuDAO();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        
        if (session == null || session.getAttribute("customer") == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        Boolean isAdmin = (Boolean) session.getAttribute("isAdmin");
        if (isAdmin == null || !isAdmin) {
            response.sendRedirect("DashboardServlet");
            return;
        }
        
        String action = request.getParameter("action");
        
        if ("delete".equals(action)) {
            String foodIdParam = request.getParameter("foodId");
            try {
                int foodId = Integer.parseInt(foodIdParam);
                if (menuDAO.deleteMenuItem(foodId)) {
                    request.setAttribute("success", "Menu item deleted successfully!");
                } else {
                    request.setAttribute("error", "Failed to delete menu item!");
                }
            } catch (NumberFormatException e) {
                request.setAttribute("error", "Invalid food ID!");
            }
        } else if ("edit".equals(action)) {
            String foodIdParam = request.getParameter("foodId");
            try {
                int foodId = Integer.parseInt(foodIdParam);
                Menu menu = menuDAO.getMenuItemById(foodId);
                request.setAttribute("editMenu", menu);
            } catch (NumberFormatException e) {
                request.setAttribute("error", "Invalid food ID!");
            }
        }
        
        List<Menu> menuList = menuDAO.getAllMenuItemsForAdmin();
        request.setAttribute("menuList", menuList);
        request.getRequestDispatcher("manageMenu.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        
        if (session == null || session.getAttribute("customer") == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        Boolean isAdmin = (Boolean) session.getAttribute("isAdmin");
        if (isAdmin == null || !isAdmin) {
            response.sendRedirect("DashboardServlet");
            return;
        }
        
        String action = request.getParameter("action");
        
        // Handle bulk delete action first (no form validation needed)
        if ("bulkDelete".equals(action)) {
            String[] selectedIds = request.getParameterValues("selectedItems");
            if (selectedIds != null && selectedIds.length > 0) {
                int deletedCount = 0;
                for (String idStr : selectedIds) {
                    try {
                        int foodId = Integer.parseInt(idStr);
                        if (menuDAO.deleteMenuItem(foodId)) {
                            deletedCount++;
                        }
                    } catch (NumberFormatException e) {
                        // Skip invalid IDs
                    }
                }
                if (deletedCount > 0) {
                    request.setAttribute("success", deletedCount + " menu item(s) deleted successfully!");
                } else {
                    request.setAttribute("error", "Failed to delete selected items!");
                }
            } else {
                request.setAttribute("error", "Please select items to delete!");
            }
            
            List<Menu> menuList = menuDAO.getAllMenuItemsForAdmin();
            request.setAttribute("menuList", menuList);
            request.getRequestDispatcher("manageMenu.jsp").forward(request, response);
            return;
        }
        
        // Handle add/update actions (need form validation)
        String name = request.getParameter("name");
        String category = request.getParameter("category");
        String priceParam = request.getParameter("price");
        String availabilityParam = request.getParameter("availability");
        
        // Store form data in request attributes to retain values on error
        request.setAttribute("formName", name);
        request.setAttribute("formCategory", category);
        request.setAttribute("formPrice", priceParam);
        request.setAttribute("formAvailability", availabilityParam);
        
        // Trim inputs
        if (name != null) name = name.trim();
        if (category != null) category = category.trim();
        if (priceParam != null) priceParam = priceParam.trim();
        
        // Validation: Check for empty fields
        if (name == null || name.isEmpty() ||
            category == null || category.isEmpty() ||
            priceParam == null || priceParam.isEmpty()) {
            
            request.setAttribute("error", "Name, Category and Price are required!");
            List<Menu> menuList = menuDAO.getAllMenuItemsForAdmin();
            request.setAttribute("menuList", menuList);
            request.getRequestDispatcher("manageMenu.jsp").forward(request, response);
            return;
        }
        
        // Validation: Check if name contains "null" (case insensitive)
        if (name.toLowerCase().contains("null")) {
            request.setAttribute("error", "Menu item name cannot contain the word 'null'!");
            List<Menu> menuList = menuDAO.getAllMenuItemsForAdmin();
            request.setAttribute("menuList", menuList);
            request.getRequestDispatcher("manageMenu.jsp").forward(request, response);
            return;
        }
        
        try {
            double price = Double.parseDouble(priceParam);
            
            // Validate price is positive
            if (price <= 0) {
                request.setAttribute("error", "Price must be greater than 0!");
                List<Menu> menuList = menuDAO.getAllMenuItemsForAdmin();
                request.setAttribute("menuList", menuList);
                request.getRequestDispatcher("manageMenu.jsp").forward(request, response);
                return;
            }
            
            // Validate minimum price based on category
            double minPrice = getMinimumPrice(category);
            if (price < minPrice) {
                request.setAttribute("error", "Minimum price for " + category + " is ₹" + minPrice + "!");
                List<Menu> menuList = menuDAO.getAllMenuItemsForAdmin();
                request.setAttribute("menuList", menuList);
                request.getRequestDispatcher("manageMenu.jsp").forward(request, response);
                return;
            }
            
            boolean availability = "on".equals(availabilityParam);
            
            if ("add".equals(action)) {
                // Check for duplicate menu item name (case insensitive)
                if (menuDAO.isMenuItemNameExists(name)) {
                    request.setAttribute("error", "Menu item with this name already exists! Please choose a different name.");
                    List<Menu> menuList = menuDAO.getAllMenuItemsForAdmin();
                    request.setAttribute("menuList", menuList);
                    request.getRequestDispatcher("manageMenu.jsp").forward(request, response);
                    return;
                }
                
                Menu menu = new Menu(name, category, price, availability);
                if (menuDAO.addMenuItem(menu)) {
                    // Clear form data on success
                    request.removeAttribute("formName");
                    request.removeAttribute("formCategory");
                    request.removeAttribute("formPrice");
                    request.removeAttribute("formAvailability");
                    request.setAttribute("success", "Menu item added successfully!");
                } else {
                    request.setAttribute("error", "Failed to add menu item!");
                }
            } else if ("update".equals(action)) {
                String foodIdParam = request.getParameter("foodId");
                int foodId = Integer.parseInt(foodIdParam);
                
                // Check for duplicate menu item name excluding current item (case insensitive)
                if (menuDAO.isMenuItemNameExistsExcludingId(name, foodId)) {
                    request.setAttribute("error", "Menu item with this name already exists! Please choose a different name.");
                    List<Menu> menuList = menuDAO.getAllMenuItemsForAdmin();
                    request.setAttribute("menuList", menuList);
                    Menu editMenu = menuDAO.getMenuItemById(foodId);
                    request.setAttribute("editMenu", editMenu);
                    request.getRequestDispatcher("manageMenu.jsp").forward(request, response);
                    return;
                }
                
                Menu menu = new Menu(name, category, price, availability);
                menu.setFoodId(foodId);
                
                if (menuDAO.updateMenuItem(menu)) {
                    // Clear form data on success
                    request.removeAttribute("formName");
                    request.removeAttribute("formCategory");
                    request.removeAttribute("formPrice");
                    request.removeAttribute("formAvailability");
                    request.setAttribute("success", "Menu item updated successfully!");
                } else {
                    request.setAttribute("error", "Failed to update menu item!");
                }
            }
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Invalid price or food ID!");
        }
        
        List<Menu> menuList = menuDAO.getAllMenuItemsForAdmin();
        request.setAttribute("menuList", menuList);
        request.getRequestDispatcher("manageMenu.jsp").forward(request, response);
    }
    
    // Helper method to get minimum price based on category
    private double getMinimumPrice(String category) {
        switch (category.toLowerCase()) {
            case "starters":
                return 30.0;
            case "main course":
                return 40.0;
            case "desserts":
                return 30.0;
            case "beverages":
                return 20.0;
            default:
                return 10.0; // Default minimum price
        }
    }
}
