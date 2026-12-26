package com.foodiehub.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

import java.io.IOException;

/**
 * LogoutServlet
 * -------------
 * What it does: Logs out the current user.
 * Why it is needed: Clears the HttpSession so the account cannot stay logged in.
 */
@WebServlet("/logout")
public class LogoutServlet extends HttpServlet {

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        boolean wasStaffOrAdmin = false;
        HttpSession oldSession = request.getSession(false);
        if (oldSession != null) {
            Object u = oldSession.getAttribute("user");
            if (u instanceof com.foodiehub.model.User && ((com.foodiehub.model.User) u).isStaffOrAdmin()) {
                wasStaffOrAdmin = true;
            }
            oldSession.invalidate(); // Deletes logged-in user and cart from session
        }

        // Start a fresh session just to show a friendly logout message
        request.getSession(true).setAttribute("successMessage", "You have been logged out successfully.");
        if (wasStaffOrAdmin) {
            response.sendRedirect(request.getContextPath() + "/admin");
        } else {
            response.sendRedirect(request.getContextPath() + "/home");
        }
    }
}
