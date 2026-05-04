package com.eventplanner.servlet;

import com.eventplanner.dao.AssignmentDAO;
import com.eventplanner.dao.EventDAO;
import com.eventplanner.dao.UserDAO;
import com.eventplanner.model.Assignment;
import com.eventplanner.model.Event;
import com.eventplanner.model.User;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.time.LocalDate;

@WebServlet("/admin/assignments")
public class AssignmentServlet extends HttpServlet {

    private final AssignmentDAO assignmentDAO = new AssignmentDAO();
    private final UserDAO userDAO = new UserDAO();
    private final EventDAO eventDAO = new EventDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String action = req.getParameter("action");
        if (action == null) action = "list";

        switch (action) {
            case "new":
                req.setAttribute("employees", userDAO.findAllEmployees());
                req.setAttribute("events", eventDAO.findAll());
                req.getRequestDispatcher("/WEB-INF/jsp/admin/assignment-form.jsp").forward(req, resp);
                break;
            case "delete":
                Long delId = Long.parseLong(req.getParameter("id"));
                assignmentDAO.delete(delId);
                resp.sendRedirect(req.getContextPath() + "/admin/assignments?success=deleted");
                break;
            case "event":
                Long eventId = Long.parseLong(req.getParameter("eventId"));
                req.setAttribute("event", eventDAO.findById(eventId));
                req.setAttribute("assignments", assignmentDAO.findByEventId(eventId));
                req.getRequestDispatcher("/WEB-INF/jsp/admin/event-team.jsp").forward(req, resp);
                break;
            default:
                req.setAttribute("assignments", assignmentDAO.findAll());
                req.getRequestDispatcher("/WEB-INF/jsp/admin/assignments.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        Long employeeId = Long.parseLong(req.getParameter("employeeId"));
        Long eventId = Long.parseLong(req.getParameter("eventId"));
        LocalDate startDate = LocalDate.parse(req.getParameter("startDate"));
        LocalDate endDate = LocalDate.parse(req.getParameter("endDate"));
        String notes = req.getParameter("notes");

        if (assignmentDAO.assignmentExists(employeeId, eventId)) {
            req.setAttribute("error", "Cet employé est déjà affecté à cet événement.");
            req.setAttribute("employees", userDAO.findAllEmployees());
            req.setAttribute("events", eventDAO.findAll());
            req.getRequestDispatcher("/WEB-INF/jsp/admin/assignment-form.jsp").forward(req, resp);
            return;
        }

        User employee = userDAO.findById(employeeId);
        Event event = eventDAO.findById(eventId);
        Assignment assignment = new Assignment(employee, event, startDate, endDate, notes);
        assignmentDAO.save(assignment);
        resp.sendRedirect(req.getContextPath() + "/admin/assignments?success=created");
    }
}
