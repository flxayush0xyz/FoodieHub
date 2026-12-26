package com.foodiehub.controller;

import com.foodiehub.dao.UserDAO;
import com.foodiehub.model.User;
import com.foodiehub.util.PasswordUtil;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

/**
 * RegisterServlet
 * ---------------
 * What it does: Handles customer account registration.
 * Why it is needed: Validates the form, prevents duplicate emails, hashes the password,
 *                   and saves the new customer in MySQL.
 */
@WebServlet("/register")
public class RegisterServlet extends HttpServlet {

    private final UserDAO userDAO = new UserDAO();

    // GET: Show the registration page
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("/register.jsp").forward(request, response);
    }

    // POST: Process the registration form
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // 1. Read values typed by the user in register.jsp
        String fullName = request.getParameter("fullName");
        String email = request.getParameter("email");
        String password = request.getParameter("password");
        String confirmPassword = request.getParameter("confirmPassword");
        String phone = request.getParameter("phone");
        String address = request.getParameter("address");

        // 2. Clean extra spaces
        fullName = (fullName == null) ? "" : fullName.trim();
        email = (email == null) ? "" : email.trim().toLowerCase();
        password = (password == null) ? "" : password;
        confirmPassword = (confirmPassword == null) ? "" : confirmPassword;
        phone = (phone == null) ? "" : phone.trim();
        address = (address == null) ? "" : address.trim();

        // 3. Simple beginner-friendly validations using if-else
        if (fullName.isEmpty() || email.isEmpty() || password.isEmpty()
                || phone.isEmpty() || address.isEmpty()) {
            request.setAttribute("error", "Please fill in all required fields.");
            request.getRequestDispatcher("/register.jsp").forward(request, response);
            return;
        }

        if (password.length() < 6) {
            request.setAttribute("error", "Password must be at least 6 characters long.");
            request.getRequestDispatcher("/register.jsp").forward(request, response);
            return;
        }

        if (!password.equals(confirmPassword)) {
            request.setAttribute("error", "Password and Confirm Password do not match.");
            request.getRequestDispatcher("/register.jsp").forward(request, response);
            return;
        }

        if (userDAO.emailExists(email)) {
            request.setAttribute("error", "This email is already registered. Please login instead.");
            request.getRequestDispatcher("/register.jsp").forward(request, response);
            return;
        }

        // 4. Create User object and hash the password before saving
        User newUser = new User();
        newUser.setFullName(fullName);
        newUser.setEmail(email);
        newUser.setPassword(PasswordUtil.hashPassword(password));
        newUser.setPhone(phone);
        newUser.setAddress(address);
        newUser.setRole("CUSTOMER"); // Every new signup is a CUSTOMER

        // 5. Save to MySQL
        boolean saved = userDAO.registerUser(newUser);
        if (saved) {
            request.getSession().setAttribute("successMessage",
                    "Account created successfully! Please login with your email and password.");
            response.sendRedirect(request.getContextPath() + "/login");
        } else {
            request.setAttribute("error", "Could not register right now. Please check database connection.");
            request.getRequestDispatcher("/register.jsp").forward(request, response);
        }
    }
}
