package com.canteen.servlet;

import java.io.IOException;
import java.util.List;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.canteen.dao.OrderDAO;
import com.canteen.model.Order;

@WebServlet("/AllOrdersServlet")
public class AllOrdersServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private OrderDAO orderDAO;
    
    public void init() {
        orderDAO = new OrderDAO();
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
        
        List<Order> allOrders = orderDAO.getAllOrders();
        request.setAttribute("allOrders", allOrders);
        request.getRequestDispatcher("allOrders.jsp").forward(request, response);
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
        
        String orderIdParam = request.getParameter("orderId");
        String status = request.getParameter("status");
        
        try {
            int orderId = Integer.parseInt(orderIdParam);
            if (orderDAO.updateOrderStatus(orderId, status)) {
                request.setAttribute("success", "Order status updated successfully!");
            } else {
                request.setAttribute("error", "Failed to update order status!");
            }
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Invalid order ID!");
        }
        
        List<Order> allOrders = orderDAO.getAllOrders();
        request.setAttribute("allOrders", allOrders);
        request.getRequestDispatcher("allOrders.jsp").forward(request, response);
    }
}
