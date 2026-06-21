package com.busbooking.util;

import com.busbooking.model.User;
import com.busbooking.model.Admin;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;
import java.io.IOException;

public class SessionUtil {

    // Check if user is logged in
    public static boolean isUserLoggedIn(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        return session != null && session.getAttribute("loggedInUser") != null;
    }

    // Check if admin is logged in
    public static boolean isAdminLoggedIn(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        return session != null && session.getAttribute("loggedInAdmin") != null;
    }

    // Get logged in user
    public static User getLoggedInUser(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        if (session != null) {
            return (User) session.getAttribute("loggedInUser");
        }
        return null;
    }

    // Get logged in admin
    public static Admin getLoggedInAdmin(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        if (session != null) {
            return (Admin) session.getAttribute("loggedInAdmin");
        }
        return null;
    }

    // Redirect if user not logged in
    public static boolean requireUserLogin(HttpServletRequest request,
            HttpServletResponse response) throws IOException {
        if (!isUserLoggedIn(request)) {
            response.sendRedirect(request.getContextPath() + "/pages/login.jsp");
            return false;
        }
        return true;
    }

    // Redirect if admin not logged in
    public static boolean requireAdminLogin(HttpServletRequest request,
            HttpServletResponse response) throws IOException {
        if (!isAdminLoggedIn(request)) {
            response.sendRedirect(
                request.getContextPath() + "/pages/admin/adminLogin.jsp");
            return false;
        }
        return true;
    }

    // Invalidate session
    public static void invalidateSession(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        if (session != null) {
            session.invalidate();
        }
    }
}