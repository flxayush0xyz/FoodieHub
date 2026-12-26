package com.foodiehub.controller;

import com.foodiehub.dao.UserDAO;
import com.foodiehub.model.User;
import com.foodiehub.util.PasswordUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

/**
 * AdminPortalServlet
 * ------------------
 * What it does: Single entry point (/admin) for the Admin & Staff Portal.
 * Why it is needed: Keeps Admin & Staff login separate from the Customer website.
 */
@WebServlet({"/admin", "/admin/"})
public class AdminPortalServlet extends HttpServlet {

    private final UserDAO userDAO = new UserDAO();

    // GET: If already logged in as Admin/Staff, open Dashboard; otherwise show Admin Login page
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        HttpSession session = request.getSession(false);
        User user = (session == null) ? null : (User) session.getAttribute("user");

        if (user != null && user.isStaffOrAdmin()) {
            response.sendRedirect(request.getContextPath() + "/admin/dashboard");
            return;
        }

        request.getRequestDispatcher("/admin/login.jsp").forward(request, response);
    }

    // POST: Check Admin or Staff email & password
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        if (email == null || email.trim().isEmpty() || password == null || password.isEmpty()) {
            request.setAttribute("error", "Please enter both email and password.");
            request.getRequestDispatcher("/admin/login.jsp").forward(request, response);
            return;
        }

        String hashedPassword = PasswordUtil.hashPassword(password);
        User user = userDAO.loginUser(email.trim().toLowerCase(), hashedPassword);

        if (user == null || !user.isStaffOrAdmin()) {
            request.setAttribute("error", "Access denied. Only Admin or Staff accounts can sign in here.");
            request.getRequestDispatcher("/admin/login.jsp").forward(request, response);
            return;
        }

        HttpSession session = request.getSession(true);
        session.setAttribute("user", user);
        session.setAttribute("successMessage", "Welcome to Admin & Staff Portal, " + user.getFullName() + "!");
        response.sendRedirect(request.getContextPath() + "/admin/dashboard");
    }
}
