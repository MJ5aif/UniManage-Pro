package com.unimanage.filter;

import com.unimanage.util.SessionUtil;
import javax.servlet.*;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;

import java.io.IOException;

/**
 * Authentication filter to protect secured pages
 */
public class AuthenticationFilter implements Filter {

    @Override
    public void doFilter(ServletRequest request, ServletResponse response, FilterChain chain)
            throws IOException, ServletException {
        
        HttpServletRequest httpRequest = (HttpServletRequest) request;
        HttpServletResponse httpResponse = (HttpServletResponse) response;

        // Check if user is logged in
        if (!SessionUtil.isLoggedIn(httpRequest)) {
            httpResponse.sendRedirect(httpRequest.getContextPath() + "/index.jsp?error=Please+login+first");
            return;
        }

        // Check role-based access
        String requestURI = httpRequest.getRequestURI();
        String userType = SessionUtil.getUserType(httpRequest);

        if (requestURI.contains("/student/") && !SessionUtil.TYPE_STUDENT.equals(userType)) {
            httpResponse.sendRedirect(httpRequest.getContextPath() + "/index.jsp?error=Unauthorized+access");
            return;
        }

        if (requestURI.contains("/teacher/") && !SessionUtil.TYPE_TEACHER.equals(userType)) {
            httpResponse.sendRedirect(httpRequest.getContextPath() + "/index.jsp?error=Unauthorized+access");
            return;
        }

        if (requestURI.contains("/admin/") && !SessionUtil.TYPE_ADMIN.equals(userType)) {
            httpResponse.sendRedirect(httpRequest.getContextPath() + "/index.jsp?error=Unauthorized+access");
            return;
        }

        // User is authenticated and authorized, proceed with request
        chain.doFilter(request, response);
    }

    @Override
    public void init(FilterConfig filterConfig) throws ServletException {
        // Initialization if needed
    }

    @Override
    public void destroy() {
        // Cleanup if needed
    }
}
