package com.busbooking.servlet;

import com.busbooking.dao.UserDAO;
import com.busbooking.model.User;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/UserServlet")
public class UserServlet extends HttpServlet {

    private UserDAO userDAO = new UserDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        switch (action) {
            case "register":
                registerUser(request, response);
                break;
            case "login":
                loginUser(request, response);
                break;
            case "updateProfile":
                updateProfile(request, response);
                break;
            case "updatePassword":
                updatePassword(request, response);
                break;
            default:
                response.sendRedirect(request.getContextPath() + "/HomeServlet");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if (action == null) {
            response.sendRedirect(request.getContextPath() + "/HomeServlet");
            return;
        }

        switch (action) {
            case "logout":
                logoutUser(request, response);
                break;
            case "profile":
                showProfile(request, response);
                break;
            default:
                response.sendRedirect(request.getContextPath() + "/HomeServlet");
        }
    }

    private void registerUser(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String fullName = request.getParameter("fullName");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String phone = request.getParameter("phone");

        if (userDAO.emailExists(email)) {
            request.setAttribute("errorMessage", "Email already registered! Please login.");
            request.getRequestDispatcher("/pages/register.jsp")
                   .forward(request, response);
            return;
        }

        User user = new User();
        user.setFullName(fullName);
        user.setEmail(email);
        user.setPassword(password);
        user.setPhone(phone);

        boolean success = userDAO.registerUser(user);

        if (success) {
            request.setAttribute("successMessage", "Registration successful! Please login.");
            request.getRequestDispatcher("/pages/login.jsp")
                   .forward(request, response);
        } else {
            request.setAttribute("errorMessage", "Registration failed! Please try again.");
            request.getRequestDispatcher("/pages/register.jsp")
                   .forward(request, response);
        }
    }

    private void loginUser(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        User user = userDAO.loginUser(email, password);

        if (user != null) {
            HttpSession session = request.getSession();
            session.setAttribute("loggedInUser", user);
            session.setAttribute("userId", user.getUserId());
            session.setAttribute("userName", user.getFullName());
            response.sendRedirect(request.getContextPath() + "/HomeServlet");
        } else {
            request.setAttribute("errorMessage", "Invalid email or password!");
            request.getRequestDispatcher("/pages/login.jsp")
                   .forward(request, response);
        }
    }

    private void logoutUser(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        HttpSession session = request.getSession(false);
        if (session != null) {
            session.invalidate();
        }
        response.sendRedirect(request.getContextPath() + "/pages/login.jsp");
    }

    private void showProfile(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("loggedInUser") == null) {
            response.sendRedirect(request.getContextPath() + "/pages/login.jsp");
            return;
        }

        User user = (User) session.getAttribute("loggedInUser");
        User freshUser = userDAO.getUserById(user.getUserId());
        request.setAttribute("user", freshUser);
        request.getRequestDispatcher("/pages/profile.jsp")
               .forward(request, response);
    }

    private void updateProfile(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("loggedInUser") == null) {
            response.sendRedirect(request.getContextPath() + "/pages/login.jsp");
            return;
        }

        User loggedInUser = (User) session.getAttribute("loggedInUser");

        String fullName = request.getParameter("fullName");
        String email = request.getParameter("email");
        String phone = request.getParameter("phone");

        User user = new User();
        user.setUserId(loggedInUser.getUserId());
        user.setFullName(fullName);
        user.setEmail(email);
        user.setPhone(phone);

        boolean success = userDAO.updateUser(user);

        if (success) {
            loggedInUser.setFullName(fullName);
            loggedInUser.setEmail(email);
            loggedInUser.setPhone(phone);
            session.setAttribute("loggedInUser", loggedInUser);
            session.setAttribute("userName", fullName);
            request.setAttribute("successMessage", "Profile updated successfully!");
        } else {
            request.setAttribute("errorMessage", "Profile update failed! Please try again.");
        }

        User freshUser = userDAO.getUserById(loggedInUser.getUserId());
        request.setAttribute("user", freshUser);
        request.getRequestDispatcher("/pages/profile.jsp")
               .forward(request, response);
    }

    private void updatePassword(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        if (session == null || session.getAttribute("loggedInUser") == null) {
            response.sendRedirect(request.getContextPath() + "/pages/login.jsp");
            return;
        }

        User loggedInUser = (User) session.getAttribute("loggedInUser");

        String currentPassword = request.getParameter("currentPassword");
        String newPassword = request.getParameter("newPassword");

        User user = userDAO.loginUser(loggedInUser.getEmail(), currentPassword);

        if (user == null) {
            request.setAttribute("errorMessage", "Current password is incorrect!");
        } else {
            boolean success = userDAO.updatePassword(loggedInUser.getUserId(), newPassword);
            if (success) {
                request.setAttribute("successMessage", "Password updated successfully!");
            } else {
                request.setAttribute("errorMessage", "Password update failed! Please try again.");
            }
        }

        User freshUser = userDAO.getUserById(loggedInUser.getUserId());
        request.setAttribute("user", freshUser);
        request.getRequestDispatcher("/pages/profile.jsp")
               .forward(request, response);
    }
}