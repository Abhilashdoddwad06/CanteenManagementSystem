package com.canteen.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

import com.canteen.dao.CustomerDAO;
import com.canteen.model.Customer;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private CustomerDAO customerDAO;
    
    public void init() {
        customerDAO = new CustomerDAO();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        request.getRequestDispatcher("login.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String loginId = request.getParameter("loginId");
        String password = request.getParameter("password");
        
        // Trim inputs
        if (loginId != null) loginId = loginId.trim();
        if (password != null) password = password.trim();
        
        // Validation: Check for empty fields
        if (loginId == null || loginId.isEmpty() || password == null || password.isEmpty()) {
            request.setAttribute("error", "Please enter both Login ID and Password!");
            request.getRequestDispatcher("login.jsp").forward(request, response);
            return;
        }
        
        Customer customer = customerDAO.validateLogin(loginId, password);
        
        if (customer != null) {
            HttpSession session = request.getSession();
            session.setAttribute("customer", customer);
            session.setAttribute("loginId", loginId);
            
            // Check if admin
            if ("admin".equals(loginId)) {
                session.setAttribute("isAdmin", true);
                response.sendRedirect("DashboardServlet?type=admin");
            } else {
                session.setAttribute("isAdmin", false);
                response.sendRedirect("DashboardServlet?type=customer");
            }
        } else {
            request.setAttribute("error", "Invalid Login ID or Password! Please check your credentials.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        }
    }
}
