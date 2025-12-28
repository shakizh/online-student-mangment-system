package controller;

import java.io.IOException;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import model.User;
import model.UserDAO;

public class RegisterServlet extends HttpServlet {
    
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        // وەرگرتنی داتا
        String fullname = request.getParameter("fullname");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirm_password");
        
        // Validation لە Server-Side
        // 1. چێکی دووبارەبوونەوەی پاسۆرد
        if (!password.equals(confirmPassword)) {
            response.sendRedirect("auth/register.jsp?error=1");
            return;
        }
        
        // 2. چێکی درێژی پاسۆرد
        if (password.length() < 6) {
            response.sendRedirect("auth/register.jsp?error=3");
            return;
        }
        
        // دروستکردنی بەکارهێنەری نوێ
        User newUser = new User(fullname, email, password);
        
        // تاقیکردنەوەی Email (ئەگەر هەبوو)
        if (UserDAO.checkEmailExists(email)) {
            response.sendRedirect("auth/register.jsp?error=2");
            return;
        }
        
        // ذخیره در دیتابیس
        int result = UserDAO.register(newUser);
        
        if (result > 0) {
            // سەرکەوتوو
            response.sendRedirect("auth/login.jsp?success=1");
        } else {
            // شکست
            response.sendRedirect("auth/register.jsp?error=4");
        }
    }
    
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        // ئەگەر کەسێک بە GET گەیشت، ڕەوانەی Register پەیج بکە
        response.sendRedirect("auth/register.jsp");
    }
}