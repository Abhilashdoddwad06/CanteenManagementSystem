package com.canteen.servlet;

import java.io.IOException;
import java.sql.Date;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.canteen.dao.MenuDAO;
import com.canteen.dao.OrderDAO;
import com.canteen.model.Menu;
import com.canteen.model.Order;

@WebServlet("/OrderServlet")
public class OrderServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private OrderDAO orderDAO;
    private MenuDAO menuDAO;
    
    public void init() {
        orderDAO = new OrderDAO();
        menuDAO = new MenuDAO();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        
        if (session == null || session.getAttribute("customer") == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        String action = request.getParameter("action");
        String loginId = (String) session.getAttribute("loginId");
        
        if ("history".equals(action)) {
            List<Order> orderHistory = orderDAO.getOrderHistory(loginId);
            request.setAttribute("orderHistory", orderHistory);
            request.getRequestDispatcher("orderHistory.jsp").forward(request, response);
        } else {
            // Show place order page
            List<Menu> menuList = menuDAO.getAllMenuItems();
            request.setAttribute("menuList", menuList);
            request.getRequestDispatcher("placeOrder.jsp").forward(request, response);
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        
        if (session == null || session.getAttribute("customer") == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        String loginId = (String) session.getAttribute("loginId");
        String[] foodIds = request.getParameterValues("foodIds");
        
        if (foodIds == null || foodIds.length == 0) {
            request.setAttribute("error", "Please select at least one food item!");
            List<Menu> menuList = menuDAO.getAllMenuItems();
            request.setAttribute("menuList", menuList);
            request.getRequestDispatcher("placeOrder.jsp").forward(request, response);
            return;
        }
        
        boolean orderPlaced = false;
        Date currentDate = new Date(System.currentTimeMillis());
        
        for (String foodId : foodIds) {
            String quantityParam = request.getParameter("quantity_" + foodId);
            
            if (quantityParam != null && !quantityParam.trim().isEmpty()) {
                try {
                    int quantity = Integer.parseInt(quantityParam);
                    
                    if (quantity > 0) {
                        Menu menuItem = menuDAO.getMenuItemById(Integer.parseInt(foodId));
                        
                        if (menuItem != null) {
                            Order order = new Order();
                            order.setUserId(loginId);
                            order.setFoodItem(menuItem.getName());
                            order.setCategory(menuItem.getCategory());
                            order.setQuantity(quantity);
                            order.setPrice(menuItem.getPrice() * quantity);
                            order.setOrderDate(currentDate);
                            order.setStatus("Pending");
                            
                            if (orderDAO.placeOrder(order)) {
                                orderPlaced = true;
                            }
                        }
                    }
                } catch (NumberFormatException e) {
                    // Skip invalid quantity
                }
            }
        }
        
        if (orderPlaced) {
            request.setAttribute("success", "Order placed successfully!");
            response.sendRedirect("OrderServlet?action=history");
        } else {
            request.setAttribute("error", "Failed to place order! Please try again.");
            List<Menu> menuList = menuDAO.getAllMenuItems();
            request.setAttribute("menuList", menuList);
            request.getRequestDispatcher("placeOrder.jsp").forward(request, response);
        }
    }
}
