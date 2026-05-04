package com.eventplanner.servlet;

import com.eventplanner.dao.AssignmentDAO;
import com.eventplanner.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/employee/planning")
public class EmployeePlanningServlet extends HttpServlet {

    private final AssignmentDAO assignmentDAO = new AssignmentDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        User loggedUser = (User) session.getAttribute("loggedUser");

        req.setAttribute("assignments", assignmentDAO.findByEmployeeId(loggedUser.getId()));
        req.getRequestDispatcher("/WEB-INF/jsp/employee/planning.jsp").forward(req, resp);
    }
}
