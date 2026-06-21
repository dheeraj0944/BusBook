package com.busbooking.servlet;

import com.busbooking.dao.BusDAO;
import com.busbooking.model.Bus;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

@WebServlet("/BusServlet")
public class BusServlet extends HttpServlet {

    private BusDAO busDAO = new BusDAO();

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        switch (action) {
            case "add":
                addBus(request, response);
                break;
            case "update":
                updateBus(request, response);
                break;
            default:
                response.sendRedirect(request.getContextPath() + "/BusServlet?action=list");
        }
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if (action == null) {
            response.sendRedirect(request.getContextPath() + "/BusServlet?action=list");
            return;
        }

        switch (action) {
            case "list":
                listBuses(request, response);
                break;
            case "showAdd":
                showAddForm(request, response);
                break;
            case "showEdit":
                showEditForm(request, response);
                break;
            case "delete":
                deleteBus(request, response);
                break;
            default:
                response.sendRedirect(request.getContextPath() + "/BusServlet?action=list");
        }
    }

    // 1. List all buses
    private void listBuses(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!isAdminLoggedIn(request)) {
            response.sendRedirect(request.getContextPath() + "/pages/admin/adminLogin.jsp");
            return;
        }

        request.setAttribute("busList", busDAO.getAllBuses());
        request.getRequestDispatcher("pages/admin/manageBuses.jsp")
               .forward(request, response);
    }

    // 2. Show add bus form
    private void showAddForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!isAdminLoggedIn(request)) {
            response.sendRedirect(request.getContextPath() + "/pages/admin/adminLogin.jsp");
            return;
        }

        request.getRequestDispatcher("pages/admin/addBus.jsp")
               .forward(request, response);
    }

    // 3. Show edit bus form
    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!isAdminLoggedIn(request)) {
            response.sendRedirect(request.getContextPath() + "/pages/admin/adminLogin.jsp");
            return;
        }

        int busId = Integer.parseInt(request.getParameter("busId"));
        Bus bus = busDAO.getBusById(busId);

        if (bus == null) {
            request.setAttribute("errorMessage", "Bus not found!");
            listBuses(request, response);
            return;
        }

        request.setAttribute("bus", bus);
        request.getRequestDispatcher("pages/admin/editBus.jsp")
               .forward(request, response);
    }

    // 4. Add a new bus
    private void addBus(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!isAdminLoggedIn(request)) {
            response.sendRedirect(request.getContextPath() + "/pages/admin/adminLogin.jsp");
            return;
        }

        String busName = request.getParameter("busName");
        String busNumber = request.getParameter("busNumber");
        String busType = request.getParameter("busType");
        int totalSeats = Integer.parseInt(request.getParameter("totalSeats"));

        // Check if bus number already exists
        if (busDAO.busNumberExists(busNumber)) {
            request.setAttribute("errorMessage", "Bus number already exists!");
            request.getRequestDispatcher("pages/admin/addBus.jsp")
                   .forward(request, response);
            return;
        }

        Bus bus = new Bus();
        bus.setBusName(busName);
        bus.setBusNumber(busNumber);
        bus.setBusType(busType);
        bus.setTotalSeats(totalSeats);
        bus.setBusImage("");

        boolean success = busDAO.addBus(bus);

        if (success) {
            request.setAttribute("successMessage", "Bus added successfully!");
        } else {
            request.setAttribute("errorMessage", "Failed to add bus! Please try again.");
        }

        listBuses(request, response);
    }

    // 5. Update a bus
    private void updateBus(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!isAdminLoggedIn(request)) {
            response.sendRedirect(request.getContextPath() + "/pages/admin/adminLogin.jsp");
            return;
        }

        int busId = Integer.parseInt(request.getParameter("busId"));
        String busName = request.getParameter("busName");
        String busNumber = request.getParameter("busNumber");
        String busType = request.getParameter("busType");
        int totalSeats = Integer.parseInt(request.getParameter("totalSeats"));

        Bus bus = new Bus();
        bus.setBusId(busId);
        bus.setBusName(busName);
        bus.setBusNumber(busNumber);
        bus.setBusType(busType);
        bus.setTotalSeats(totalSeats);
        bus.setBusImage("");

        boolean success = busDAO.updateBus(bus);

        if (success) {
            request.setAttribute("successMessage", "Bus updated successfully!");
        } else {
            request.setAttribute("errorMessage", "Failed to update bus! Please try again.");
        }

        listBuses(request, response);
    }

    // 6. Delete a bus
    private void deleteBus(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        if (!isAdminLoggedIn(request)) {
            response.sendRedirect(request.getContextPath() + "/pages/admin/adminLogin.jsp");
            return;
        }

        int busId = Integer.parseInt(request.getParameter("busId"));
        boolean success = busDAO.deleteBus(busId);

        if (success) {
            request.setAttribute("successMessage", "Bus deleted successfully!");
        } else {
            request.setAttribute("errorMessage", "Failed to delete bus! Please try again.");
        }

        listBuses(request, response);
    }

    // Helper method — check if admin is logged in
    private boolean isAdminLoggedIn(HttpServletRequest request) {
        HttpSession session = request.getSession(false);
        return session != null && session.getAttribute("loggedInAdmin") != null;
    }
}