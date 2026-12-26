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
 * LoginServlet
 * ------------
 * What it does: Logs in both customers and admins.
 * Why it is needed: Verifies email/password in MySQL and saves the User object in HttpSession.
 */
@WebServlet("/login")
public class LoginServlet extends HttpServlet {

    private final UserDAO userDAO = new UserDAO();

    // GET: Show login page
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/login.jsp").forward(request, response);
    }

    // POST: Check email and password
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String email = request.getParameter("email");
        String password = request.getParameter("password");

        if (email == null || email.trim().isEmpty() || password == null || password.isEmpty()) {
            request.setAttribute("error", "Please enter both email and password.");
            request.getRequestDispatcher("/login.jsp").forward(request, response);
            return;
        }

        // Hash the typed password so it matches the hash saved in MySQL
        String hashedPassword = PasswordUtil.hashPassword(password);
        User user = userDAO.loginUser(email.trim().toLowerCase(), hashedPassword);

        if (user == null) {
            request.setAttribute("error", "Invalid email or password. Please try again.");
            request.getRequestDispatcher("/login.jsp").forward(request, response);
            return;
        }

        // Save user inside HttpSession so every page knows who is logged in
        HttpSession session = request.getSession(true);
        session.setAttribute("user", user);
        session.setAttribute("successMessage", "Welcome back, " + user.getFullName() + "!");

        // Send admins/staff to Admin Portal and customers to the Menu page
        if (user.isStaffOrAdmin()) {
            response.sendRedirect(request.getContextPath() + "/admin/dashboard");
        } else {
            response.sendRedirect(request.getContextPath() + "/home");
        }
    }
}
