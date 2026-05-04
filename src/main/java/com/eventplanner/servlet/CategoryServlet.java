package com.eventplanner.servlet;

import com.eventplanner.dao.CategoryDAO;
import com.eventplanner.model.Category;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/admin/categories")
public class CategoryServlet extends HttpServlet {

    private final CategoryDAO categoryDAO = new CategoryDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String action = req.getParameter("action");
        if (action == null) action = "list";

        switch (action) {
            case "new":
                req.getRequestDispatcher("/WEB-INF/jsp/admin/category-form.jsp").forward(req, resp);
                break;
            case "edit":
                Long id = Long.parseLong(req.getParameter("id"));
                req.setAttribute("category", categoryDAO.findById(id));
                req.getRequestDispatcher("/WEB-INF/jsp/admin/category-form.jsp").forward(req, resp);
                break;
            case "delete":
                Long delId = Long.parseLong(req.getParameter("id"));
                categoryDAO.delete(delId);
                resp.sendRedirect(req.getContextPath() + "/admin/categories?success=deleted");
                break;
            default:
                req.setAttribute("categories", categoryDAO.findAll());
                req.getRequestDispatcher("/WEB-INF/jsp/admin/categories.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String action = req.getParameter("action");
        String name = req.getParameter("name").trim();
        String description = req.getParameter("description").trim();

        if ("create".equals(action)) {
            categoryDAO.save(new Category(name, description));
            resp.sendRedirect(req.getContextPath() + "/admin/categories?success=created");
        } else if ("update".equals(action)) {
            Long id = Long.parseLong(req.getParameter("id"));
            Category cat = categoryDAO.findById(id);
            cat.setName(name);
            cat.setDescription(description);
            categoryDAO.update(cat);
            resp.sendRedirect(req.getContextPath() + "/admin/categories?success=updated");
        }
    }
}
