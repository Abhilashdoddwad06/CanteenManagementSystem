package com.canteen.model;

public class Menu {
    private int foodId;
    private String name;
    private String category;
    private double price;
    private boolean availability;
    
    // Default constructor
    public Menu() {}
    
    // Parameterized constructor
    public Menu(String name, String category, double price, boolean availability) {
        this.name = name;
        this.category = category;
        this.price = price;
        this.availability = availability;
    }
    
    // Getters and Setters
    public int getFoodId() { return foodId; }
    public void setFoodId(int foodId) { this.foodId = foodId; }
    
    public String getName() { return name; }
    public void setName(String name) { this.name = name; }
    
    public String getCategory() { return category; }
    public void setCategory(String category) { this.category = category; }
    
    public double getPrice() { return price; }
    public void setPrice(double price) { this.price = price; }
    
    public boolean isAvailability() { return availability; }
    public void setAvailability(boolean availability) { this.availability = availability; }
}
