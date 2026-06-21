package com.busbooking.servlet;

import com.busbooking.dao.AdminDAO;
import com.busbooking.dao.BookingDAO;
import com.busbooking.dao.BusDAO;
import com.busbooking.dao.CancellationDAO;
import com.busbooking.dao.RouteDAO;
import com.busbooking.dao.ScheduleDAO;
import com.busbooking.dao.UserDAO;
import com.busbooking.model.Admin;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/AdminServlet")
public class AdminServlet extends HttpServlet {

    private AdminDAO adminDAO = new AdminDAO();
    private UserDAO userDAO = new UserDAO();
    private BusDAO busDAO = new BusDAO();
    private RouteDAO routeDAO = new RouteDAO();
    private ScheduleDAO scheduleDAO = new ScheduleDAO();
    private BookingDAO bookingDAO = new BookingDAO();
    private CancellationDAO cancellationDAO = new CancellationDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        switch (action) {
            case "login":
                loginAdmin(request, response);
                break;
            default:
                response.sendRedirect(request.getContextPath() + "/pages/admin/adminLogin.jsp");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if (action == null) {
            response.sendRedirect(request.getContextPath() + "/pages/admin/adminLogin.jsp");
            return;
        }

        switch (action) {
            case "logout":
                logoutAdmin(request, response);
                break;
            case "dashboard":
                showDashboard(request, response);
                break;
            case "viewUsers":
                viewUsers(request, response);
                break;
            case "viewBookings":
                viewBookings(request, response);
                break;
            default:
                response.sendRedirect(request.getContextPath() + "/pages/admin/adminLogin.jsp");
        }
    }

    // 1. Admin login
    private void loginAdmin(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String username = request.getParameter("username");
        String password = request.getParameter("password");

        Admin admin = adminDAO.loginAdmin(username, password);

        if (admin != null) {
            HttpSession session = request.getSession();
            session.setAttribute("loggedInAdmin", admin);
            session.setAttribute("adminUsername", admin.getUsername());
            response.sendRedirect(request.getContextPath() + "/AdminServlet?action=dashboard");
        } else {
            request.setAttribute("errorMessage", "Invalid username or password!");
            request.getRequestDispatcher("pages/admin/adminLogin.jsp")
                   .forward(request, response);
        }
    }

    // 2. Admin logout
    private void logoutAdmin(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        HttpSession session = request.getSession(false);
        if (session != null) {
            session.invalidate();
        }
        response.sendRedirect(request.getContextPath() + "/pages/admin/adminLogin.jsp");
    }

    // 3. Show admin dashboard
    private void showDashboard(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Check admin session
        if (!isAdminLoggedIn(request)) {
            response.sendRedirect(request.getContextPath() + "/pages/admin/adminLogin.jsp");
            return;
        }

        // Fetch stats for dashboard cards
        int totalUsers = userDAO.getAllUsers().size();
        int totalBuses = busDAO.getAllBuses().size();
        int totalRoutes = routeDAO.getAllRoutes().size();
        int totalBookings = bookingDAO.getTotalBookings();
        int totalCancellations = cancellationDAO.getTotalCancellations();
        double totalRevenue = bookingDAO.getTotalRevenue();

        request.setAttribute("totalUsers", totalUsers);
        request.setAttribute("totalBuses", totalBuses);
        request.setAttribute("totalRoutes", totalRoutes);
        request.setAttribute("totalBookings", totalBookings);
        request.setAttribute("totalCancellations", totalCancellations);
        request.setAttribute("totalRevenue", totalRevenue);

        request.getRequestDispatcher("pages/admin/adminDashboard.jsp")
               .forward(request, response);
    }

    // 4. View all users
    private void viewUsers(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!isAdminLoggedIn(request)) {
            response.sendRedirect(request.getContextPath() + "/pages/admin/adminLogin.jsp");
            return;
        }

        request.setAttribute("userList", userDAO.getAllUsers());
        request.getRequestDispatcher("pages/admin/manageUsers.jsp")
               .forward(request, response);
    }

    // 5. View all bookings
    private void viewBookings(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!isAdminLoggedIn(request)) {
            response.sendRedirect(request.getContextPath() + "/pages/admin/adminLogin.jsp");
            return;
        }

        request.setAttribute("bookingList", bookingDAO.getAllBookings());
        request.getRequestDispatcher("pages/admin/viewBookings.jsp")
               .forward(request, response);
    }

    // Helper method — check if admin is logged in
    private boolean isAdminLoggedIn(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        return session != null && session.getAttribute("loggedInAdmin") != null;
    }
}