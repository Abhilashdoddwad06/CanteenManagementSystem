package com.canteen.servlet;

import java.io.IOException;
import java.util.regex.Pattern;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import com.canteen.dao.CustomerDAO;
import com.canteen.dao.DatabaseConnection;
import com.canteen.model.Customer;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {
    private static final long serialVersionUID = 1L;
    private CustomerDAO customerDAO;
    
    // Email pattern for validation
    private static final Pattern EMAIL_PATTERN = Pattern.compile("^[A-Za-z0-9+_.-]+@([A-Za-z0-9.-]+\\.[A-Za-z]{2,})$");
    // Phone pattern for Indian mobile numbers
    private static final Pattern PHONE_PATTERN = Pattern.compile("^[6-9]\\d{9}$");
    
    public void init() {
        customerDAO = new CustomerDAO();
        // Initialize database on first servlet load
        DatabaseConnection.initializeDatabase();
    }

    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        // Get suggested customer ID for placeholder
        int lastId = customerDAO.getLastCustomerId();
        int suggestedId = (lastId >= 1000) ? lastId + 1 : 1001;
        request.setAttribute("suggestedId", suggestedId);
        request.getRequestDispatcher("register.jsp").forward(request, response);
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String loginId = request.getParameter("loginId");
        String name = request.getParameter("name");
        String email = request.getParameter("email");
        String address = request.getParameter("address");
        String phone = request.getParameter("phone");
        String password = request.getParameter("password");
        
        // Trim all inputs
        if (loginId != null) loginId = loginId.trim();
        if (name != null) name = name.trim();
        if (email != null) email = email.trim();
        if (address != null) address = address.trim();
        if (phone != null) phone = phone.trim();
        if (password != null) password = password.trim();
        
        // Store form data in request attributes to retain values on error
        request.setAttribute("loginId", loginId);
        request.setAttribute("name", name);
        request.setAttribute("email", email);
        request.setAttribute("address", address);
        request.setAttribute("phone", phone);
        request.setAttribute("password", password);
        
        // Get suggested customer ID for placeholder
        int lastId = customerDAO.getLastCustomerId();
        int suggestedId = (lastId >= 1000) ? lastId + 1 : 1001;
        request.setAttribute("suggestedId", suggestedId);
        
        // Validation: Check for empty fields
        if (loginId == null || loginId.isEmpty() ||
            name == null || name.isEmpty() ||
            email == null || email.isEmpty() ||
            address == null || address.isEmpty() ||
            phone == null || phone.isEmpty() ||
            password == null || password.isEmpty()) {
            
            request.setAttribute("error", "All fields are mandatory!");
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }
        
        // Validation: Check if Customer ID is numeric
        if (!isNumeric(loginId)) {
            request.setAttribute("error", "Customer ID must be a valid number! Please enter only digits.");
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }
        
        // Validation: Check if Customer ID is a positive integer
        try {
            int customerId = Integer.parseInt(loginId);
            if (customerId <= 0) {
                request.setAttribute("error", "Customer ID must be a positive number greater than 0!");
                request.getRequestDispatcher("register.jsp").forward(request, response);
                return;
            }
            if (customerId < 1000) {
                request.setAttribute("error", "Customer ID must be at least 1000 or higher!");
                request.getRequestDispatcher("register.jsp").forward(request, response);
                return;
            }
        } catch (NumberFormatException e) {
            request.setAttribute("error", "Customer ID must be a valid integer number!");
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }
        
        // Validation: Check if name contains "null" (case insensitive)
        if (name.toLowerCase().contains("null")) {
            request.setAttribute("error", "Name cannot contain the word 'null'!");
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }
        
        // Validation: Check if email contains "null" (case insensitive)
        if (email.toLowerCase().contains("null")) {
            request.setAttribute("error", "Email cannot contain the word 'null'!");
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }
        
        // Validation: Email format
        if (!EMAIL_PATTERN.matcher(email).matches()) {
            request.setAttribute("error", "Please enter a valid email address!");
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }
        
        // Validation: Email uniqueness
        if (customerDAO.isEmailExists(email)) {
            request.setAttribute("error", "Email address already exists! Please use a different email.");
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }
        
        // Validation: Login ID uniqueness
        if (customerDAO.isLoginIdExists(loginId)) {
            request.setAttribute("error", "Customer ID already exists! Please choose a different one.");
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }
        
        // Validation: Phone number format
        if (!PHONE_PATTERN.matcher(phone).matches()) {
            request.setAttribute("error", "Please enter a valid 10-digit Indian mobile number starting with 6, 7, 8, or 9!");
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }
        
        // Validation: Check for invalid phone patterns
        if (isInvalidPhonePattern(phone)) {
            request.setAttribute("error", "Please enter a valid phone number! Repeated digits or sequential numbers are not allowed.");
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }
        
        // Validation: Phone uniqueness
        if (customerDAO.isPhoneExists(phone)) {
            request.setAttribute("error", "Phone number already exists! Please use a different phone number.");
            request.getRequestDispatcher("register.jsp").forward(request, response);
            return;
        }
        
        // All validations passed, create customer
        Customer customer = new Customer(loginId, name, email, address, phone, password);
        
        if (customerDAO.registerCustomer(customer)) {
            // Clear form data attributes on success
            request.removeAttribute("loginId");
            request.removeAttribute("name");
            request.removeAttribute("email");
            request.removeAttribute("address");
            request.removeAttribute("phone");
            request.removeAttribute("password");
            
            request.setAttribute("success", "Registration successful! Please login with your credentials.");
            request.getRequestDispatcher("login.jsp").forward(request, response);
        } else {
            request.setAttribute("error", "Registration failed! Please try again.");
            request.getRequestDispatcher("register.jsp").forward(request, response);
        }
    }
    
    // Helper method to check if string is numeric
    private boolean isNumeric(String str) {
        if (str == null || str.isEmpty()) {
            return false;
        }
        try {
            Integer.parseInt(str);
            return true;
        } catch (NumberFormatException e) {
            return false;
        }
    }
    
    // Helper method to check for invalid phone patterns
    private boolean isInvalidPhonePattern(String phone) {
        // Check for all same digits (e.g., 7777777777)
        if (phone.chars().distinct().count() == 1) {
            return true;
        }
        
        // Check for sequential numbers
        if ("1234567890".equals(phone) || "0123456789".equals(phone)) {
            return true;
        }
        
        // Check for ascending sequence
        boolean isAscending = true;
        for (int i = 1; i < phone.length(); i++) {
            if (Character.getNumericValue(phone.charAt(i)) != Character.getNumericValue(phone.charAt(i-1)) + 1) {
                isAscending = false;
                break;
            }
        }
        
        // Check for descending sequence
        boolean isDescending = true;
        for (int i = 1; i < phone.length(); i++) {
            if (Character.getNumericValue(phone.charAt(i)) != Character.getNumericValue(phone.charAt(i-1)) - 1) {
                isDescending = false;
                break;
            }
        }
        
        return isAscending || isDescending;
    }
}
