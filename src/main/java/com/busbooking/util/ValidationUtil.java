package com.busbooking.util;

public class ValidationUtil {

    // Validate email format
    public static boolean isValidEmail(String email) {
        if (email == null || email.trim().isEmpty()) return false;
        return email.matches("^[A-Za-z0-9+_.-]+@[A-Za-z0-9.-]+$");
    }

    // Validate phone number (10 digits)
    public static boolean isValidPhone(String phone) {
        if (phone == null || phone.trim().isEmpty()) return false;
        return phone.matches("[0-9]{10}");
    }

    // Validate password length
    public static boolean isValidPassword(String password) {
        return password != null && password.length() >= 6;
    }

    // Check if string is null or empty
    public static boolean isEmpty(String value) {
        return value == null || value.trim().isEmpty();
    }

    // Validate age
    public static boolean isValidAge(int age) {
        return age >= 1 && age <= 120;
    }

    // Sanitize string input
    public static String sanitize(String input) {
        if (input == null) return "";
        return input.trim()
                    .replaceAll("<", "&lt;")
                    .replaceAll(">", "&gt;")
                    .replaceAll("\"", "&quot;");
    }
}