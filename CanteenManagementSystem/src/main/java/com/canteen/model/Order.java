package com.canteen.model;

import java.sql.Date;

public class Order {
    private int orderId;
    private String userId;
    private String foodItem;
    private String category;
    private int quantity;
    private double price;
    private Date orderDate;
    private String status;
    
    // Default constructor
    public Order() {}
    
    // Parameterized constructor
    public Order(String userId, String foodItem, String category, int quantity, double price, Date orderDate, String status) {
        this.userId = userId;
        this.foodItem = foodItem;
        this.category = category;
        this.quantity = quantity;
        this.price = price;
        this.orderDate = orderDate;
        this.status = status;
    }
    
    // Getters and Setters
    public int getOrderId() { return orderId; }
    public void setOrderId(int orderId) { this.orderId = orderId; }
    
    public String getUserId() { return userId; }
    public void setUserId(String userId) { this.userId = userId; }
    
    public String getFoodItem() { return foodItem; }
    public void setFoodItem(String foodItem) { this.foodItem = foodItem; }
    
    public String getCategory() { return category; }
    public void setCategory(String category) { this.category = category; }
    
    public int getQuantity() { return quantity; }
    public void setQuantity(int quantity) { this.quantity = quantity; }
    
    public double getPrice() { return price; }
    public void setPrice(double price) { this.price = price; }
    
    public Date getOrderDate() { return orderDate; }
    public void setOrderDate(Date orderDate) { this.orderDate = orderDate; }
    
    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
}
