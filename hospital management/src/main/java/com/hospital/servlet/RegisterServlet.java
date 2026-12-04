package com.hospital.servlet;

import java.io.IOException;

import com.hospital.dao.PatientDAO;
import com.hospital.model.Patient;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

/** Registers a brand new patient account. */
@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/register.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String fullName = LoginServlet.safe(request.getParameter("fullName"));
        String email    = LoginServlet.safe(request.getParameter("email"));
        String password = LoginServlet.safe(request.getParameter("password"));
        String confirm  = LoginServlet.safe(request.getParameter("confirmPassword"));
        String phone    = LoginServlet.safe(request.getParameter("phone"));
        String gender   = LoginServlet.safe(request.getParameter("gender"));
        String ageText  = LoginServlet.safe(request.getParameter("age"));
        String address  = LoginServlet.safe(request.getParameter("address"));

        /* keep the typed values so the form can be re-filled on error */
        request.setAttribute("fullName", fullName);
        request.setAttribute("email", email);
        request.setAttribute("phone", phone);
        request.setAttribute("gender", gender);
        request.setAttribute("age", ageText);
        request.setAttribute("address", address);

        String error = null;
        if (fullName.isEmpty() || email.isEmpty() || password.isEmpty()) {
            error = "Name, email and password are mandatory fields.";
        } else if (!password.equals(confirm)) {
            error = "Password and confirm password do not match.";
        } else if (ageText.isEmpty()) {
            error = "Please enter the patient age.";
        }

        int age = 0;
        if (error == null) {
            try {
                age = Integer.parseInt(ageText);
                if (age <= 0 || age > 120) {
                    error = "Please enter a valid age between 1 and 120.";
                }
            } catch (NumberFormatException e) {
                error = "Age must be a number.";
            }
        }

        PatientDAO dao = new PatientDAO();
        if (error == null && dao.emailExists(email)) {
            error = "This email is already registered. Please login instead.";
        }

        if (error != null) {
            request.setAttribute("error", error);
            request.getRequestDispatcher("/register.jsp").forward(request, response);
            return;
        }

        Patient patient = new Patient();
        patient.setFullName(fullName);
        patient.setEmail(email);
        patient.setPassword(password);
        patient.setPhone(phone);
        patient.setGender(gender);
        patient.setAge(age);
        patient.setAddress(address);

        if (dao.register(patient) > 0) {
            request.getSession(true).setAttribute("message",
                    "Registration successful. Please login with your email and password.");
            response.sendRedirect(request.getContextPath() + "/login.jsp");
        } else {
            request.setAttribute("error", "Registration failed. Please try again.");
            request.getRequestDispatcher("/register.jsp").forward(request, response);
        }
    }
}
