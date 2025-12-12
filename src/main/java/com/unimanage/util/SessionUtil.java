package com.unimanage.util;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;

/**
 * Utility class for managing user sessions
 */
public class SessionUtil {
    
    // Session attribute keys
    public static final String USER_ID = "userId";
    public static final String USER_TYPE = "userType";
    public static final String USER_NAME = "userName";
    public static final String USER_EMAIL = "userEmail";
    public static final String CSRF_TOKEN = "csrfToken";
    
    // User types
    public static final String TYPE_ADMIN = "admin";
    public static final String TYPE_TEACHER = "teacher";
    public static final String TYPE_STUDENT = "student";
    
    // Session timeout in seconds (30 minutes)
    private static final int SESSION_TIMEOUT = 1800;

    /**
     * Create a new session for a user
     */
    public static void createSession(HttpServletRequest request, String userId, 
                                     String userType, String userName, String userEmail) {
        HttpSession session = request.getSession(true);
        session.setMaxInactiveInterval(SESSION_TIMEOUT);
        
        session.setAttribute(USER_ID, userId);
        session.setAttribute(USER_TYPE, userType);
        session.setAttribute(USER_NAME, userName);
        session.setAttribute(USER_EMAIL, userEmail);
        session.setAttribute(CSRF_TOKEN, generateCSRFToken());
    }

    /**
     * Get user ID from session
     */
    public static String getUserId(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        if (session != null) {
            return (String) session.getAttribute(USER_ID);
        }
        return null;
    }

    /**
     * Get user type from session
     */
    public static String getUserType(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        if (session != null) {
            return (String) session.getAttribute(USER_TYPE);
        }
        return null;
    }

    /**
     * Get user name from session
     */
    public static String getUserName(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        if (session != null) {
            return (String) session.getAttribute(USER_NAME);
        }
        return null;
    }

    /**
     * Get user email from session
     */
    public static String getUserEmail(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        if (session != null) {
            return (String) session.getAttribute(USER_EMAIL);
        }
        return null;
    }

    /**
     * Check if user is logged in
     */
    public static boolean isLoggedIn(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        return session != null && session.getAttribute(USER_ID) != null;
    }

    /**
     * Check if user is admin
     */
    public static boolean isAdmin(HttpServletRequest request) {
        return TYPE_ADMIN.equals(getUserType(request));
    }

    /**
     * Check if user is teacher
     */
    public static boolean isTeacher(HttpServletRequest request) {
        return TYPE_TEACHER.equals(getUserType(request));
    }

    /**
     * Check if user is student
     */
    public static boolean isStudent(HttpServletRequest request) {
        return TYPE_STUDENT.equals(getUserType(request));
    }

    /**
     * Invalidate user session (logout)
     */
    public static void invalidateSession(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        if (session != null) {
            session.invalidate();
        }
    }

    /**
     * Generate CSRF token
     */
    private static String generateCSRFToken() {
        return java.util.UUID.randomUUID().toString();
    }

    /**
     * Get CSRF token from session
     */
    public static String getCSRFToken(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        if (session != null) {
            String token = (String) session.getAttribute(CSRF_TOKEN);
            if (token == null) {
                token = generateCSRFToken();
                session.setAttribute(CSRF_TOKEN, token);
            }
            return token;
        }
        return null;
    }

    /**
     * Verify CSRF token
     */
    public static boolean verifyCSRFToken(HttpServletRequest request, String token) {
        String sessionToken = getCSRFToken(request);
        return sessionToken != null && sessionToken.equals(token);
    }

    /**
     * Set session attribute
     */
    public static void setAttribute(HttpServletRequest request, String key, Object value) {
        HttpSession session = request.getSession(false);
        if (session != null) {
            session.setAttribute(key, value);
        }
    }

    /**
     * Get session attribute
     */
    public static Object getAttribute(HttpServletRequest request, String key) {
        HttpSession session = request.getSession(false);
        if (session != null) {
            return session.getAttribute(key);
        }
        return null;
    }

    /**
     * Remove session attribute
     */
    public static void removeAttribute(HttpServletRequest request, String key) {
        HttpSession session = request.getSession(false);
        if (session != null) {
            session.removeAttribute(key);
        }
    }
}
