package model;

import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

public class DBConnection {
    public static Connection getConnection() {
        Connection con = null;
        try {
            // Driver باربکە
            Class.forName("com.mysql.cj.jdbc.Driver");
            
            // پەیوەندی بە داتابەیسەوە (ناوی داتابەیسەکەت)
            String url = "jdbc:mysql://localhost:3306/online_student_mangment_system_db";
            String username = "root";
            String password = "";
            
            con = DriverManager.getConnection(url, username, password);
            System.out.println("✅ Database connected successfully to: online_student_mangment_system_db");
            
        } catch (ClassNotFoundException e) {
            System.out.println("❌ MySQL Driver not found!");
            e.printStackTrace();
        } catch (SQLException e) {
            System.out.println("❌ Database connection failed!");
            System.out.println("Error: " + e.getMessage());
            System.out.println("Please check: Database name should be: online_student_mangment_system_db");
            e.printStackTrace();
        }
        return con;
    }
    
    // تاقیکردنەوە
    public static void main(String[] args) {
        Connection con = getConnection();
        if (con != null) {
            System.out.println("✅ Connection test: SUCCESS - Connected to online_student_mangment_system_db");
            try { con.close(); } catch (SQLException e) {}
        } else {
            System.out.println("❌ Connection test: FAILED - Cannot connect to online_student_mangment_system_db");
        }
    }
}