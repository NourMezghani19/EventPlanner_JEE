package com.eventplanner.servlet;

import com.eventplanner.dao.AssignmentDAO;
import com.eventplanner.dao.EventDAO;
import com.eventplanner.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebServlet("/employee/team")
public class EmployeeTeamServlet extends HttpServlet {

    private final AssignmentDAO assignmentDAO = new AssignmentDAO();
    private final EventDAO eventDAO = new EventDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        HttpSession session = req.getSession(false);
        User loggedUser = (User) session.getAttribute("loggedUser");

        Long eventId = Long.parseLong(req.getParameter("eventId"));
        req.setAttribute("event", eventDAO.findById(eventId));
        req.setAttribute("assignments", assignmentDAO.findByEventId(eventId));
        req.setAttribute("loggedUserId", loggedUser.getId());
        req.getRequestDispatcher("/WEB-INF/jsp/employee/team.jsp").forward(req, resp);
    }
}
