package com.canteen.dao;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.sql.Statement;

public class DatabaseConnection {
    private static final String DB_URL = "jdbc:derby:CanteenDB;create=true";
    private static final String DRIVER = "org.apache.derby.jdbc.EmbeddedDriver";
    private static boolean isInitialized = false;
    
    static {
        try {
            Class.forName(DRIVER);
            System.out.println("Derby driver loaded successfully!");
            
        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        }
    }
    
    public static Connection getConnection() throws SQLException {
    	System.out.println("Derby will store DB at: " + new java.io.File("CanteenDB").getAbsolutePath());
        Connection conn = DriverManager.getConnection(DB_URL);
        
        // Initialize database only once
        if (!isInitialized) {
            synchronized (DatabaseConnection.class) {
                if (!isInitialized) {
                    initializeTables(conn);
                    isInitialized = true;
                }
            }
        }
        
        return conn;
    }
    
    private static void initializeTables(Connection conn) {
        try {
            Statement stmt = conn.createStatement();
            
            // Create Customer table
            try {
                stmt.executeUpdate("CREATE TABLE Customer (" +
                    "Customer_Id INTEGER NOT NULL GENERATED ALWAYS AS IDENTITY (START WITH 1, INCREMENT BY 1) PRIMARY KEY," +
                    "Login_id VARCHAR(50) UNIQUE NOT NULL," +
                    "Name VARCHAR(100)," +
                    "Email VARCHAR(100)," +
                    "Address VARCHAR(255)," +
                    "Phone VARCHAR(15)," +
                    "Password VARCHAR(100))");
                System.out.println("Customer table created successfully!");
            } catch (SQLException e) {
                if (!e.getSQLState().equals("X0Y32")) { // X0Y32 = Table already exists
                    e.printStackTrace();
                }
            }
            
            // Create Menu table
            try {
                stmt.executeUpdate("CREATE TABLE Menu (" +
                    "Food_Id INTEGER NOT NULL GENERATED ALWAYS AS IDENTITY (START WITH 1, INCREMENT BY 1) PRIMARY KEY," +
                    "Name VARCHAR(100)," +
                    "Category VARCHAR(100)," +
                    "Price DOUBLE," +
                    "Availability BOOLEAN)");
                System.out.println("Menu table created successfully!");
            } catch (SQLException e) {
                if (!e.getSQLState().equals("X0Y32")) { // X0Y32 = Table already exists
                    e.printStackTrace();
                }
            }
            
            // Create Orders table
            try {
                stmt.executeUpdate("CREATE TABLE Orders (" +
                    "Order_Id INTEGER NOT NULL GENERATED ALWAYS AS IDENTITY (START WITH 1, INCREMENT BY 1) PRIMARY KEY," +
                    "User_Id VARCHAR(50)," +
                    "Food_Item VARCHAR(100)," +
                    "Category VARCHAR(100)," +
                    "Quantity INTEGER," +
                    "Price DOUBLE," +
                    "Order_Date DATE," +
                    "Status VARCHAR(50))");
                System.out.println("Orders table created successfully!");
            } catch (SQLException e) {
                if (!e.getSQLState().equals("X0Y32")) { // X0Y32 = Table already exists
                    e.printStackTrace();
                }
            }
            
            // Insert sample data
            insertSampleData(stmt);
            
            stmt.close();
            System.out.println("Database initialization completed!");
            
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
    
    private static void insertSampleData(Statement stmt) {
        // Insert admin user
        try {
            stmt.executeUpdate("INSERT INTO Customer (Login_id, Name, Email, Address, Phone, Password) " +
                "VALUES ('admin', 'Admin User', 'admin@mail.com', 'Admin Office', '7418529638', 'admin123')");
            System.out.println("Admin user created!");
        } catch (SQLException e) {
            // Admin might already exist
            System.out.println("Admin user already exists or insertion failed: " + e.getMessage());
        }
        
        // Insert sample menu items
        try {
            stmt.executeUpdate("INSERT INTO Menu (Name, Category, Price, Availability) VALUES " +
                "('Chicken Burger', 'Main Course', 150.0, true)");
            stmt.executeUpdate("INSERT INTO Menu (Name, Category, Price, Availability) VALUES " +
                "('Veg Sandwich', 'Snacks', 80.0, true)");
            stmt.executeUpdate("INSERT INTO Menu (Name, Category, Price, Availability) VALUES " +
                "('Pizza', 'Main Course', 200.0, true)");
            stmt.executeUpdate("INSERT INTO Menu (Name, Category, Price, Availability) VALUES " +
                "('Coffee', 'Beverages', 30.0, true)");
            stmt.executeUpdate("INSERT INTO Menu (Name, Category, Price, Availability) VALUES " +
                "('Tea', 'Beverages', 20.0, true)");
            stmt.executeUpdate("INSERT INTO Menu (Name, Category, Price, Availability) VALUES " +
                "('Samosa', 'Snacks', 15.0, true)");
            System.out.println("Sample menu items inserted!");
        } catch (SQLException e) {
            // Sample data might already exist
            System.out.println("Sample menu data already exists or insertion failed: " + e.getMessage());
        }
    }
    
    public static void initializeDatabase() {
        try (Connection conn = getConnection()) {
            // Database will be initialized automatically in getConnection()
            System.out.println("Database connection established and initialized!");
        } catch (SQLException e) {
            e.printStackTrace();
        }
    }
}
