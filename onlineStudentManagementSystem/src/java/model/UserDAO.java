package model;

import java.sql.*;

public class UserDAO {
    
    // تاقیکردنەوەی Login
    public static boolean validate(String email, String password) {
        boolean status = false;
        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        
        try {
            con = DBConnection.getConnection();
            if (con == null) {
                System.out.println("❌ Connection is null! Database: online_student_mangment_system_db");
                return false;
            }
            
            System.out.println("🔍 Checking login for: " + email);
            
            ps = con.prepareStatement("SELECT * FROM users WHERE email = ? AND password = ?");
            ps.setString(1, email);
            ps.setString(2, password);
            
            rs = ps.executeQuery();
            status = rs.next();
            
            if (status) {
                System.out.println("✅ Login successful for: " + email + " in online_student_mangment_system_db");
            } else {
                System.out.println("❌ Login failed for: " + email);
            }
            
        } catch (Exception e) {
            System.out.println("❌ Login error: " + e.getMessage());
            System.out.println("Database: online_student_mangment_system_db");
            e.printStackTrace();
        } finally {
            try { if (rs != null) rs.close(); } catch (SQLException e) {}
            try { if (ps != null) ps.close(); } catch (SQLException e) {}
            try { if (con != null) con.close(); } catch (SQLException e) {}
        }
        return status;
    }
    
    // تۆمارکردنی بەکارهێنەری نوێ
    public static int register(User user) {
        int status = 0;
        Connection con = null;
        PreparedStatement ps = null;
        
        try {
            con = DBConnection.getConnection();
            System.out.println("📝 Registering user: " + user.getEmail() + " in online_student_mangment_system_db");
            
            ps = con.prepareStatement("INSERT INTO users (fullname, email, password) VALUES (?, ?, ?)");
            ps.setString(1, user.getFullname());
            ps.setString(2, user.getEmail());
            ps.setString(3, user.getPassword());
            
            status = ps.executeUpdate();
            System.out.println("✅ User registered in online_student_mangment_system_db: " + user.getEmail());
            
        } catch (Exception e) {
            System.out.println("❌ Registration error in online_student_mangment_system_db: " + e.getMessage());
            e.printStackTrace();
        } finally {
            try { if (ps != null) ps.close(); } catch (SQLException e) {}
            try { if (con != null) con.close(); } catch (SQLException e) {}
        }
        return status;
    }
    
    // چێکی Email ئەگەر هەیە
    public static boolean checkEmailExists(String email) {
        boolean exists = false;
        Connection con = null;
        PreparedStatement ps = null;
        ResultSet rs = null;
        
        try {
            con = DBConnection.getConnection();
            ps = con.prepareStatement("SELECT id FROM users WHERE email = ?");
            ps.setString(1, email);
            
            rs = ps.executeQuery();
            exists = rs.next();
            
            if (exists) {
                System.out.println("⚠️ Email already exists in online_student_mangment_system_db: " + email);
            }
            
        } catch (Exception e) {
            System.out.println("❌ Error checking email in online_student_mangment_system_db: " + e.getMessage());
            e.printStackTrace();
        } finally {
            try { if (rs != null) rs.close(); } catch (SQLException e) {}
            try { if (ps != null) ps.close(); } catch (SQLException e) {}
            try { if (con != null) con.close(); } catch (SQLException e) {}
        }
        return exists;
    }
}