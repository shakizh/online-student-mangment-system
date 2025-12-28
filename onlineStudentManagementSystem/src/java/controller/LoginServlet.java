package controller;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;
import model.UserDAO;

public class LoginServlet extends HttpServlet {
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        response.setContentType("text/html");
        
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        
        System.out.println("🔐 Login attempt for: " + email);
        
        // تاقیکردنەوەی سادە (بدون دیتابیس)
        boolean isValid = false;
        
        // Test accounts
        if (email != null && password != null) {
            if (email.equals("admin@example.com") && password.equals("admin123")) {
                isValid = true;
            } else if (email.equals("test@example.com") && password.equals("test123")) {
                isValid = true;
            } else {
                // Try database
                isValid = UserDAO.validate(email, password);
            }
        }
        
        if (isValid) {
            // Create session
            HttpSession session = request.getSession(true);
            session.setAttribute("user", email);
            session.setMaxInactiveInterval(30 * 60); // 30 minutes
            
            System.out.println("✅ Login successful for: " + email);
            System.out.println("➡️ Redirecting to: dashboard.jsp");
            
            // Redirect to dashboard
            response.sendRedirect("dashboard.jsp");
            
        } else {
            System.out.println("❌ Login failed for: " + email);
            response.sendRedirect("auth/login.jsp?error=1&email=" + email);
        }
    }
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // Redirect to login page if accessed directly
        response.sendRedirect("auth/login.jsp");
    }
}