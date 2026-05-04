package com.eventplanner.servlet;

import com.eventplanner.dao.CategoryDAO;
import com.eventplanner.dao.UserDAO;
import com.eventplanner.model.Category;
import com.eventplanner.model.User;
import org.mindrot.jbcrypt.BCrypt;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/admin/users")
public class UserManagementServlet extends HttpServlet {

    private final UserDAO userDAO = new UserDAO();
    private final CategoryDAO categoryDAO = new CategoryDAO();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String action = req.getParameter("action");
        if (action == null) action = "list";

        switch (action) {
            case "new":
                req.setAttribute("categories", categoryDAO.findAll());
                req.getRequestDispatcher("/WEB-INF/jsp/admin/user-form.jsp").forward(req, resp);
                break;
            case "edit":
                Long id = Long.parseLong(req.getParameter("id"));
                User user = userDAO.findById(id);
                req.setAttribute("user", user);
                req.setAttribute("categories", categoryDAO.findAll());
                req.getRequestDispatcher("/WEB-INF/jsp/admin/user-form.jsp").forward(req, resp);
                break;
            case "delete":
                Long delId = Long.parseLong(req.getParameter("id"));
                userDAO.delete(delId);
                resp.sendRedirect(req.getContextPath() + "/admin/users?success=deleted");
                break;
            default:
                req.setAttribute("users", userDAO.findAll());
                req.getRequestDispatcher("/WEB-INF/jsp/admin/users.jsp").forward(req, resp);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String action = req.getParameter("action");
        req.setCharacterEncoding("UTF-8");

        String idParam = req.getParameter("id");
        String username = req.getParameter("username").trim();
        String fullName = req.getParameter("fullName").trim();
        String email = req.getParameter("email").trim();
        String password = req.getParameter("password");
        String categoryIdParam = req.getParameter("categoryId");

        if ("create".equals(action)) {
            if (userDAO.usernameExists(username)) {
                req.setAttribute("error", "Ce nom d'utilisateur existe déjà.");
                req.setAttribute("categories", categoryDAO.findAll());
                req.getRequestDispatcher("/WEB-INF/jsp/admin/user-form.jsp").forward(req, resp);
                return;
            }
            User newUser = new User(username, BCrypt.hashpw(password, BCrypt.gensalt()),
                fullName, email, User.Role.EMPLOYEE);
            if (categoryIdParam != null && !categoryIdParam.isEmpty()) {
                newUser.setCategory(categoryDAO.findById(Long.parseLong(categoryIdParam)));
            }
            userDAO.save(newUser);
            resp.sendRedirect(req.getContextPath() + "/admin/users?success=created");

        } else if ("update".equals(action)) {
            Long id = Long.parseLong(idParam);
            User user = userDAO.findById(id);
            user.setFullName(fullName);
            user.setEmail(email);
            if (password != null && !password.isEmpty()) {
                user.setPassword(BCrypt.hashpw(password, BCrypt.gensalt()));
            }
            if (categoryIdParam != null && !categoryIdParam.isEmpty()) {
                user.setCategory(categoryDAO.findById(Long.parseLong(categoryIdParam)));
            } else {
                user.setCategory(null);
            }
            userDAO.update(user);
            resp.sendRedirect(req.getContextPath() + "/admin/users?success=updated");
        }
    }
}
