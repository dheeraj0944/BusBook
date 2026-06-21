package com.busbooking.servlet;

import com.busbooking.dao.RouteDAO;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/HomeServlet")
public class HomeServlet extends HttpServlet {

    private RouteDAO routeDAO = new RouteDAO();

    @Override
    protected void doGet(HttpServletRequest request,
            HttpServletResponse response)
            throws ServletException, IOException {

        // Load sources and destinations for search dropdowns
        request.setAttribute("sourceList", routeDAO.getAllSources());
        request.setAttribute("destinationList", routeDAO.getAllDestinations());
        request.getRequestDispatcher("index.jsp").forward(request, response);
    }
}