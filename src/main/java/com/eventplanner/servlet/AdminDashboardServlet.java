package com.eventplanner.servlet;

import com.eventplanner.dao.AssignmentDAO;
import com.eventplanner.dao.EventDAO;
import com.eventplanner.dao.UserDAO;
import com.eventplanner.dao.CategoryDAO;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/admin/dashboard")
public class AdminDashboardServlet extends HttpServlet {

    private final UserDAO userDAO = new UserDAO();
    private final EventDAO eventDAO = new EventDAO();
    private final CategoryDAO categoryDAO = new CategoryDAO();
    private final AssignmentDAO assignmentDAO = new AssignmentDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setAttribute("totalEmployees", userDAO.findAllEmployees().size());
        req.setAttribute("totalEvents", eventDAO.findAll().size());
        req.setAttribute("totalCategories", categoryDAO.findAll().size());
        req.setAttribute("totalAssignments", assignmentDAO.findAll().size());
        req.setAttribute("recentEvents", eventDAO.findAll());
        req.getRequestDispatcher("/WEB-INF/jsp/admin/dashboard.jsp").forward(req, resp);
    }
}
