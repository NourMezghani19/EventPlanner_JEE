package com.eventplanner.servlet;

import com.eventplanner.dao.EventDAO;
import com.eventplanner.model.Event;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.time.LocalDate;

@WebServlet("/admin/events")
public class EventServlet extends HttpServlet {

    private final EventDAO eventDAO = new EventDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String action = req.getParameter("action");
        if (action == null) action = "list";

        switch (action) {
            case "new":
                req.getRequestDispatcher("/WEB-INF/jsp/admin/event-form.jsp").forward(req, resp);
                break;
            case "edit":
                Long id = Long.parseLong(req.getParameter("id"));
                req.setAttribute("event", eventDAO.findById(id));
                req.getRequestDispatcher("/WEB-INF/jsp/admin/event-form.jsp").forward(req, resp);
                break;
            case "delete":
                Long delId = Long.parseLong(req.getParameter("id"));
                eventDAO.delete(delId);
                resp.sendRedirect(req.getContextPath() + "/admin/events?success=deleted");
                break;
            default:
                req.setAttribute("events", eventDAO.findAll());
                req.getRequestDispatcher("/WEB-INF/jsp/admin/events.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String action = req.getParameter("action");
        String name = req.getParameter("name").trim();
        String description = req.getParameter("description").trim();
        String location = req.getParameter("location").trim();
        LocalDate startDate = LocalDate.parse(req.getParameter("startDate"));
        LocalDate endDate = LocalDate.parse(req.getParameter("endDate"));

        if ("create".equals(action)) {
            eventDAO.save(new Event(name, description, startDate, endDate, location));
            resp.sendRedirect(req.getContextPath() + "/admin/events?success=created");
        } else if ("update".equals(action)) {
            Long id = Long.parseLong(req.getParameter("id"));
            Event event = eventDAO.findById(id);
            event.setName(name);
            event.setDescription(description);
            event.setLocation(location);
            event.setStartDate(startDate);
            event.setEndDate(endDate);
            eventDAO.update(event);
            resp.sendRedirect(req.getContextPath() + "/admin/events?success=updated");
        }
    }
}
