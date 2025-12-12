package com.unimanage.util;

import org.apache.commons.validator.routines.EmailValidator;
import org.apache.commons.lang3.StringUtils;

import java.time.LocalDate;
import java.time.format.DateTimeFormatter;
import java.time.format.DateTimeParseException;
import java.util.regex.Pattern;

/**
 * Utility class for validating user inputs
 */
public class ValidationUtil {
    
    private static final Pattern PHONE_PATTERN = Pattern.compile("^[+]?[0-9]{10,15}$");
    private static final Pattern STUDENT_ID_PATTERN = Pattern.compile("^[0-9]{10}$");
    private static final Pattern TEACHER_ID_PATTERN = Pattern.compile("^T[0-9]{3,}$");
    private static final Pattern COURSE_CODE_PATTERN = Pattern.compile("^[A-Z]{3}[0-9]{3}$");
    private static final Pattern NAME_PATTERN = Pattern.compile("^[a-zA-Z\\s.'-]{2,100}$");
    
    private static final EmailValidator emailValidator = EmailValidator.getInstance();

    /**
     * Validate email address
     */
    public static boolean isValidEmail(String email) {
        return email != null && emailValidator.isValid(email);
    }

    /**
     * Validate phone number
     */
    public static boolean isValidPhone(String phone) {
        return phone != null && PHONE_PATTERN.matcher(phone).matches();
    }

    /**
     * Validate student ID format
     */
    public static boolean isValidStudentId(String studentId) {
        return studentId != null && STUDENT_ID_PATTERN.matcher(studentId).matches();
    }

    /**
     * Validate teacher ID format
     */
    public static boolean isValidTeacherId(String teacherId) {
        return teacherId != null && TEACHER_ID_PATTERN.matcher(teacherId).matches();
    }

    /**
     * Validate course code format
     */
    public static boolean isValidCourseCode(String courseCode) {
        return courseCode != null && COURSE_CODE_PATTERN.matcher(courseCode).matches();
    }

    /**
     * Validate name (person's name)
     */
    public static boolean isValidName(String name) {
        return name != null && NAME_PATTERN.matcher(name).matches();
    }

    /**
     * Validate that a string is not empty
     */
    public static boolean isNotEmpty(String str) {
        return StringUtils.isNotBlank(str);
    }

    /**
     * Validate date format (yyyy-MM-dd)
     */
    public static boolean isValidDate(String dateStr) {
        if (dateStr == null) return false;
        try {
            LocalDate.parse(dateStr, DateTimeFormatter.ISO_LOCAL_DATE);
            return true;
        } catch (DateTimeParseException e) {
            return false;
        }
    }

    /**
     * Validate that date is in the past
     */
    public static boolean isDateInPast(String dateStr) {
        if (!isValidDate(dateStr)) return false;
        LocalDate date = LocalDate.parse(dateStr);
        return date.isBefore(LocalDate.now());
    }

    /**
     * Validate semester number (1-8)
     */
    public static boolean isValidSemester(int semester) {
        return semester >= 1 && semester <= 8;
    }

    /**
     * Validate CGPA (0.00-4.00)
     */
    public static boolean isValidCGPA(double cgpa) {
        return cgpa >= 0.0 && cgpa <= 4.0;
    }

    /**
     * Validate marks (0-100)
     */
    public static boolean isValidMarks(double marks) {
        return marks >= 0.0 && marks <= 100.0;
    }

    /**
     * Validate credits (0.5-6.0)
     */
    public static boolean isValidCredits(double credits) {
        return credits >= 0.5 && credits <= 6.0;
    }

    /**
     * Sanitize input to prevent XSS attacks
     */
    public static String sanitizeInput(String input) {
        if (input == null) return null;
        return input.replaceAll("<", "&lt;")
                   .replaceAll(">", "&gt;")
                   .replaceAll("\"", "&quot;")
                   .replaceAll("'", "&#x27;")
                   .replaceAll("/", "&#x2F;");
    }

    /**
     * Validate username (alphanumeric, underscore, 3-50 chars)
     */
    public static boolean isValidUsername(String username) {
        if (username == null) return false;
        return username.matches("^[a-zA-Z0-9_]{3,50}$");
    }

    /**
     * Check if string contains SQL keywords (basic SQL injection prevention)
     */
    public static boolean containsSQLKeywords(String input) {
        if (input == null) return false;
        String lowerInput = input.toLowerCase();
        String[] sqlKeywords = {"select", "insert", "update", "delete", "drop", "create", 
                                "alter", "truncate", "exec", "execute", "script", "union"};
        for (String keyword : sqlKeywords) {
            if (lowerInput.contains(keyword)) {
                return true;
            }
        }
        return false;
    }
}
