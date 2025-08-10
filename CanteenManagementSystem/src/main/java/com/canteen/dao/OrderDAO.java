package com.canteen.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;
import com.canteen.model.Order;

public class OrderDAO {
    
    public boolean placeOrder(Order order) {
        String sql = "INSERT INTO Orders (User_Id, Food_Item, Category, Quantity, Price, Order_Date, Status) VALUES (?, ?, ?, ?, ?, ?, ?)";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, order.getUserId());
            pstmt.setString(2, order.getFoodItem());
            pstmt.setString(3, order.getCategory());
            pstmt.setInt(4, order.getQuantity());
            pstmt.setDouble(5, order.getPrice());
            pstmt.setDate(6, order.getOrderDate());
            pstmt.setString(7, order.getStatus());
            
            int result = pstmt.executeUpdate();
            return result > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public List<Order> getOrderHistory(String userId) {
        List<Order> orderList = new ArrayList<>();
        String sql = "SELECT * FROM Orders WHERE User_Id = ? ORDER BY Order_Date DESC";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, userId);
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                Order order = new Order();
                order.setOrderId(rs.getInt("Order_Id"));
                order.setUserId(rs.getString("User_Id"));
                order.setFoodItem(rs.getString("Food_Item"));
                order.setCategory(rs.getString("Category"));
                order.setQuantity(rs.getInt("Quantity"));
                order.setPrice(rs.getDouble("Price"));
                order.setOrderDate(rs.getDate("Order_Date"));
                order.setStatus(rs.getString("Status"));
                orderList.add(order);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return orderList;
    }
    
    public List<Order> getAllOrders() {
        List<Order> orderList = new ArrayList<>();
        String sql = "SELECT o.*, c.Name as Customer_Name FROM Orders o LEFT JOIN Customer c ON o.User_Id = c.Login_id ORDER BY o.Order_Date DESC";
        
        try (Connection conn = DatabaseConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                Order order = new Order();
                order.setOrderId(rs.getInt("Order_Id"));
                order.setUserId(rs.getString("User_Id"));
                order.setFoodItem(rs.getString("Food_Item"));
                order.setCategory(rs.getString("Category"));
                order.setQuantity(rs.getInt("Quantity"));
                order.setPrice(rs.getDouble("Price"));
                order.setOrderDate(rs.getDate("Order_Date"));
                order.setStatus(rs.getString("Status"));
                orderList.add(order);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return orderList;
    }
    
    public boolean updateOrderStatus(int orderId, String status) {
        String sql = "UPDATE Orders SET Status = ? WHERE Order_Id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, status);
            pstmt.setInt(2, orderId);
            
            int result = pstmt.executeUpdate();
            return result > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
}
