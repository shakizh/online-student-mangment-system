package controller;

import jakarta.servlet.*;
import jakarta.servlet.http.*;
import java.io.IOException;

public class AuthenticationFilter implements Filter {
    
    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
        // Initialization code
    }
    
    @Override
    public void doFilter(ServletRequest request, ServletResponse response, 
                         FilterChain chain) throws IOException, ServletException {
        
        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;
        HttpSession session = httpRequest.getSession(false);
        
        String requestURI = httpRequest.getRequestURI();
        
        // Allow access to public resources
        if (requestURI.contains("auth/login.jsp") || 
            requestURI.contains("auth/register.jsp") ||
            requestURI.contains("LoginServlet") ||
            requestURI.contains("RegisterServlet") ||
            requestURI.contains("index.jsp") ||
            requestURI.endsWith(".css") ||
            requestURI.endsWith(".js") ||
            requestURI.endsWith(".png") ||
            requestURI.endsWith(".jpg")) {
            
            chain.doFilter(request, response);
            return;
        }
        
        // Check if user is logged in
        if (session != null && session.getAttribute("user") != null) {
            chain.doFilter(request, response);
        } else {
            // Redirect to login page
            httpResponse.sendRedirect(httpRequest.getContextPath() + "/auth/login.jsp");
        }
    }
    
    @Override
    public void destroy() {
        // Cleanup code
    }
}