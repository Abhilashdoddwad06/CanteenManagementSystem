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

@WebServlet("/MenuServlet")
public class MenuServlet extends HttpServlet {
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
        
        String action = request.getParameter("action");
        
        if ("search".equals(action)) {
            String searchTerm = request.getParameter("searchTerm");
            List<Menu> menuList;
            
            if (searchTerm != null && !searchTerm.trim().isEmpty()) {
                menuList = menuDAO.searchMenuItems(searchTerm.trim());
            } else {
                menuList = menuDAO.getAllMenuItems();
            }
            
            request.setAttribute("menuList", menuList);
            request.setAttribute("searchTerm", searchTerm);
        } else {
            List<Menu> menuList = menuDAO.getAllMenuItems();
            request.setAttribute("menuList", menuList);
        }
        
        request.getRequestDispatcher("viewMenuWithSearch.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        doGet(request, response);
    }
}
