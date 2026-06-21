package com.busbooking.servlet;

import com.busbooking.dao.RouteDAO;
import com.busbooking.model.Route;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/RouteServlet")
public class RouteServlet extends HttpServlet {

    private RouteDAO routeDAO = new RouteDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        switch (action) {
            case "add":
                addRoute(request, response);
                break;
            case "update":
                updateRoute(request, response);
                break;
            default:
                response.sendRedirect(request.getContextPath() + "/RouteServlet?action=list");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if (action == null) {
            response.sendRedirect(request.getContextPath() + "/RouteServlet?action=list");
            return;
        }

        switch (action) {
            case "list":
                listRoutes(request, response);
                break;
            case "showAdd":
                showAddForm(request, response);
                break;
            case "showEdit":
                showEditForm(request, response);
                break;
            case "delete":
                deleteRoute(request, response);
                break;
            default:
                response.sendRedirect(request.getContextPath() + "/RouteServlet?action=list");
        }
    }

    // 1. List all routes
    private void listRoutes(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!isAdminLoggedIn(request)) {
            response.sendRedirect(request.getContextPath() + "/pages/admin/adminLogin.jsp");
            return;
        }

        request.setAttribute("routeList", routeDAO.getAllRoutes());
        request.getRequestDispatcher("pages/admin/manageRoutes.jsp")
               .forward(request, response);
    }

    // 2. Show add route form
    private void showAddForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!isAdminLoggedIn(request)) {
            response.sendRedirect(request.getContextPath() + "/pages/admin/adminLogin.jsp");
            return;
        }

        request.getRequestDispatcher("pages/admin/addRoute.jsp")
               .forward(request, response);
    }

    // 3. Show edit route form
    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!isAdminLoggedIn(request)) {
            response.sendRedirect(request.getContextPath() + "/pages/admin/adminLogin.jsp");
            return;
        }

        int routeId = Integer.parseInt(request.getParameter("routeId"));
        Route route = routeDAO.getRouteById(routeId);

        if (route == null) {
            request.setAttribute("errorMessage", "Route not found!");
            listRoutes(request, response);
            return;
        }

        request.setAttribute("route", route);
        request.getRequestDispatcher("pages/admin/editRoute.jsp")
               .forward(request, response);
    }

    // 4. Add a new route
    private void addRoute(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!isAdminLoggedIn(request)) {
            response.sendRedirect(request.getContextPath() + "/pages/admin/adminLogin.jsp");
            return;
        }

        String source = request.getParameter("source");
        String destination = request.getParameter("destination");
        double distanceKm = Double.parseDouble(request.getParameter("distanceKm"));

        // Check if same source and destination
        if (source.equalsIgnoreCase(destination)) {
            request.setAttribute("errorMessage", "Source and destination cannot be the same!");
            request.getRequestDispatcher("pages/admin/addRoute.jsp")
                   .forward(request, response);
            return;
        }

        // Check if route already exists
        if (routeDAO.routeExists(source, destination)) {
            request.setAttribute("errorMessage", "Route already exists!");
            request.getRequestDispatcher("pages/admin/addRoute.jsp")
                   .forward(request, response);
            return;
        }

        Route route = new Route();
        route.setSource(source);
        route.setDestination(destination);
        route.setDistanceKm(distanceKm);

        boolean success = routeDAO.addRoute(route);

        if (success) {
            request.setAttribute("successMessage", "Route added successfully!");
        } else {
            request.setAttribute("errorMessage", "Failed to add route! Please try again.");
        }

        listRoutes(request, response);
    }

    // 5. Update a route
    private void updateRoute(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!isAdminLoggedIn(request)) {
            response.sendRedirect(request.getContextPath() + "/pages/admin/adminLogin.jsp");
            return;
        }

        int routeId = Integer.parseInt(request.getParameter("routeId"));
        String source = request.getParameter("source");
        String destination = request.getParameter("destination");
        double distanceKm = Double.parseDouble(request.getParameter("distanceKm"));

        // Check if same source and destination
        if (source.equalsIgnoreCase(destination)) {
            request.setAttribute("errorMessage", "Source and destination cannot be the same!");
            Route route = routeDAO.getRouteById(routeId);
            request.setAttribute("route", route);
            request.getRequestDispatcher("pages/admin/editRoute.jsp")
                   .forward(request, response);
            return;
        }

        Route route = new Route();
        route.setRouteId(routeId);
        route.setSource(source);
        route.setDestination(destination);
        route.setDistanceKm(distanceKm);

        boolean success = routeDAO.updateRoute(route);

        if (success) {
            request.setAttribute("successMessage", "Route updated successfully!");
        } else {
            request.setAttribute("errorMessage", "Failed to update route! Please try again.");
        }

        listRoutes(request, response);
    }

    // 6. Delete a route
    private void deleteRoute(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!isAdminLoggedIn(request)) {
            response.sendRedirect(request.getContextPath() + "/pages/admin/adminLogin.jsp");
            return;
        }

        int routeId = Integer.parseInt(request.getParameter("routeId"));
        boolean success = routeDAO.deleteRoute(routeId);

        if (success) {
            request.setAttribute("successMessage", "Route deleted successfully!");
        } else {
            request.setAttribute("errorMessage", "Failed to delete route! Please try again.");
        }

        listRoutes(request, response);
    }

    // Helper method — check if admin is logged in
    private boolean isAdminLoggedIn(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        return session != null && session.getAttribute("loggedInAdmin") != null;
    }
}