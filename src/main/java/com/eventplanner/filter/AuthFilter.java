package com.eventplanner.filter;

import com.eventplanner.model.User;

import javax.servlet.*;
import javax.servlet.annotation.WebFilter;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;
import java.io.IOException;

@WebFilter("/*")
public class AuthFilter implements Filter {

    @Override
    public void doFilter(ServletRequest req, ServletResponse res, FilterChain chain)
            throws IOException, ServletException {

        HttpServletRequest request = (HttpServletRequest) req;
        HttpServletResponse response = (HttpServletResponse) res;

        String uri = request.getRequestURI();
        String contextPath = request.getContextPath();

        // Allow static resources and login page
        if (uri.contains("/login") || uri.contains("/css/") ||
            uri.contains("/js/") || uri.contains("/images/")) {
            chain.doFilter(req, res);
            return;
        }

        HttpSession session = request.getSession(false);
        User loggedUser = (session != null) ? (User) session.getAttribute("loggedUser") : null;

        if (loggedUser == null) {
            response.sendRedirect(contextPath + "/login");
            return;
        }

        // Protect admin routes
        if (uri.contains("/admin/") && loggedUser.getRole() != User.Role.ADMIN) {
            response.sendRedirect(contextPath + "/employee/planning");
            return;
        }

        // Protect employee routes
        if (uri.contains("/employee/") && loggedUser.getRole() != User.Role.EMPLOYEE) {
            response.sendRedirect(contextPath + "/admin/dashboard");
            return;
        }

        chain.doFilter(req, res);
    }

    @Override public void init(FilterConfig fc) {}
    @Override public void destroy() {}
}
