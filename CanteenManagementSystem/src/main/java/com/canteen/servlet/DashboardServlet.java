package com.canteen.servlet;

import java.io.IOException;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/DashboardServlet")
public class DashboardServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        HttpSession session = request.getSession(false);
        
        if (session == null || session.getAttribute("customer") == null) {
            response.sendRedirect("login.jsp");
            return;
        }
        
        String type = request.getParameter("type");
        Boolean isAdmin = (Boolean) session.getAttribute("isAdmin");
        
        if ("admin".equals(type) && (isAdmin != null && isAdmin)) {
            request.getRequestDispatcher("dashboardAdmin.jsp").forward(request, response);
        } else if ("customer".equals(type) && (isAdmin == null || !isAdmin)) {
            request.getRequestDispatcher("dashboardCustomer.jsp").forward(request, response);
        } else {
            // Redirect based on user type
            if (isAdmin != null && isAdmin) {
                request.getRequestDispatcher("dashboardAdmin.jsp").forward(request, response);
            } else {
                request.getRequestDispatcher("dashboardCustomer.jsp").forward(request, response);
            }
        }
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }
}
