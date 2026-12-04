package com.hospital.servlet;

import java.io.IOException;

import com.hospital.dao.AdminDAO;
import com.hospital.dao.PatientDAO;
import com.hospital.model.Admin;
import com.hospital.model.Patient;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

/**
 * Handles the login of both the admin and the patient (user).
 * The form sends a "role" parameter to know which table must be checked.
 */
@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/login.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String role = safe(request.getParameter("role"));
        String username = safe(request.getParameter("username"));
        String password = safe(request.getParameter("password"));

        request.setAttribute("role", role);
        request.setAttribute("username", username);

        if (username.isEmpty() || password.isEmpty()) {
            request.setAttribute("error", "Please enter both user name and password.");
            request.getRequestDispatcher("/login.jsp").forward(request, response);
            return;
        }

        if ("admin".equals(role)) {
            Admin admin = new AdminDAO().login(username, password);
            if (admin != null) {
                HttpSession session = request.getSession(true);
                session.setAttribute("admin", admin);
                response.sendRedirect(request.getContextPath() + "/admin/dashboard.jsp");
                return;
            }
            request.setAttribute("error", "Invalid admin credentials. Please try again.");
            request.getRequestDispatcher("/login.jsp").forward(request, response);
            return;
        }

        Patient patient = new PatientDAO().login(username, password);
        if (patient != null) {
            HttpSession session = request.getSession(true);
            session.setAttribute("patient", patient);
            response.sendRedirect(request.getContextPath() + "/user/dashboard.jsp");
            return;
        }
        request.setAttribute("error", "Invalid email or password. Please try again.");
        request.getRequestDispatcher("/login.jsp").forward(request, response);
    }

    static String safe(String value) {
        return value == null ? "" : value.trim();
    }
}
