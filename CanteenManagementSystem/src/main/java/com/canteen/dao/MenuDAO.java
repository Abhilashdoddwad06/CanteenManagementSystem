package com.canteen.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.sql.Statement;
import java.util.ArrayList;
import java.util.List;
import com.canteen.model.Menu;

public class MenuDAO {
    
    public List<Menu> getAllMenuItems() {
        List<Menu> menuList = new ArrayList<>();
        String sql = "SELECT * FROM Menu WHERE Availability = true";
        
        try (Connection conn = DatabaseConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                Menu menu = new Menu();
                menu.setFoodId(rs.getInt("Food_Id"));
                menu.setName(rs.getString("Name"));
                menu.setCategory(rs.getString("Category"));
                menu.setPrice(rs.getDouble("Price"));
                menu.setAvailability(rs.getBoolean("Availability"));
                menuList.add(menu);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return menuList;
    }
    
    public List<Menu> searchMenuItems(String searchTerm) {
        List<Menu> menuList = new ArrayList<>();
        String sql = "SELECT * FROM Menu WHERE (LOWER(Name) LIKE LOWER(?) OR LOWER(Category) LIKE LOWER(?)) AND Availability = true";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            String searchPattern = "%" + searchTerm + "%";
            pstmt.setString(1, searchPattern);
            pstmt.setString(2, searchPattern);
            
            ResultSet rs = pstmt.executeQuery();
            
            while (rs.next()) {
                Menu menu = new Menu();
                menu.setFoodId(rs.getInt("Food_Id"));
                menu.setName(rs.getString("Name"));
                menu.setCategory(rs.getString("Category"));
                menu.setPrice(rs.getDouble("Price"));
                menu.setAvailability(rs.getBoolean("Availability"));
                menuList.add(menu);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return menuList;
    }
    
    public boolean isMenuItemNameExists(String itemName) {
        String sql = "SELECT COUNT(*) FROM Menu WHERE LOWER(Name) = LOWER(?)";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, itemName);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                return rs.getInt(1) > 0;
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return false;
    }
    
    public boolean isMenuItemNameExistsExcludingId(String itemName, int excludeId) {
        String sql = "SELECT COUNT(*) FROM Menu WHERE LOWER(Name) = LOWER(?) AND Food_Id != ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, itemName);
            pstmt.setInt(2, excludeId);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                return rs.getInt(1) > 0;
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return false;
    }
    
    public boolean addMenuItem(Menu menu) {
        String sql = "INSERT INTO Menu (Name, Category, Price, Availability) VALUES (?, ?, ?, ?)";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, menu.getName());
            pstmt.setString(2, menu.getCategory());
            pstmt.setDouble(3, menu.getPrice());
            pstmt.setBoolean(4, menu.isAvailability());
            
            int result = pstmt.executeUpdate();
            return result > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public boolean updateMenuItem(Menu menu) {
        String sql = "UPDATE Menu SET Name = ?, Category = ?, Price = ?, Availability = ? WHERE Food_Id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setString(1, menu.getName());
            pstmt.setString(2, menu.getCategory());
            pstmt.setDouble(3, menu.getPrice());
            pstmt.setBoolean(4, menu.isAvailability());
            pstmt.setInt(5, menu.getFoodId());
            
            int result = pstmt.executeUpdate();
            return result > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public boolean deleteMenuItem(int foodId) {
        String sql = "DELETE FROM Menu WHERE Food_Id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, foodId);
            
            int result = pstmt.executeUpdate();
            return result > 0;
            
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }
    
    public Menu getMenuItemById(int foodId) {
        String sql = "SELECT * FROM Menu WHERE Food_Id = ?";
        
        try (Connection conn = DatabaseConnection.getConnection();
             PreparedStatement pstmt = conn.prepareStatement(sql)) {
            
            pstmt.setInt(1, foodId);
            ResultSet rs = pstmt.executeQuery();
            
            if (rs.next()) {
                Menu menu = new Menu();
                menu.setFoodId(rs.getInt("Food_Id"));
                menu.setName(rs.getString("Name"));
                menu.setCategory(rs.getString("Category"));
                menu.setPrice(rs.getDouble("Price"));
                menu.setAvailability(rs.getBoolean("Availability"));
                return menu;
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return null;
    }
    
    public List<Menu> getAllMenuItemsForAdmin() {
        List<Menu> menuList = new ArrayList<>();
        String sql = "SELECT * FROM Menu";
        
        try (Connection conn = DatabaseConnection.getConnection();
             Statement stmt = conn.createStatement();
             ResultSet rs = stmt.executeQuery(sql)) {
            
            while (rs.next()) {
                Menu menu = new Menu();
                menu.setFoodId(rs.getInt("Food_Id"));
                menu.setName(rs.getString("Name"));
                menu.setCategory(rs.getString("Category"));
                menu.setPrice(rs.getDouble("Price"));
                menu.setAvailability(rs.getBoolean("Availability"));
                menuList.add(menu);
            }
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
        
        return menuList;
    }
}
