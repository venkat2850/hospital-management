package com.hospital.servlet;

import java.io.IOException;

import com.hospital.dao.PatientDAO;
import com.hospital.model.Patient;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

/** Patient profile update (user) and patient delete (admin). */
@WebServlet("/PatientServlet")
public class PatientServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final PatientDAO dao = new PatientDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/index.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String action = LoginServlet.safe(request.getParameter("action"));
        HttpSession session = request.getSession(true);

        if ("delete".equals(action)) {
            int patientId = ServletUtil.parseInt(request.getParameter("patientId"));
            boolean ok = dao.deletePatient(patientId);
            ServletUtil.flash(request, ok, ok ? "Patient record deleted successfully."
                                              : "Unable to delete the patient record.");
            ServletUtil.redirect(request, response, "/admin/patients.jsp");
            return;
        }

        /* update profile of the logged in patient */
        Patient logged = (Patient) session.getAttribute("patient");
        if (logged == null) {
            ServletUtil.redirect(request, response, "/login.jsp");
            return;
        }

        Patient p = new Patient();
        p.setPatientId(logged.getPatientId());
        p.setFullName(LoginServlet.safe(request.getParameter("fullName")));
        p.setPhone(LoginServlet.safe(request.getParameter("phone")));
        p.setGender(LoginServlet.safe(request.getParameter("gender")));
        p.setAge(ServletUtil.parseInt(request.getParameter("age")));
        p.setAddress(LoginServlet.safe(request.getParameter("address")));

        if (p.getFullName().isEmpty()) {
            ServletUtil.flash(request, false, "Name cannot be empty.");
            ServletUtil.redirect(request, response, "/user/profile.jsp");
            return;
        }

        boolean ok = dao.updateProfile(p);
        if (ok) {
            session.setAttribute("patient", dao.getPatientById(logged.getPatientId()));
        }
        ServletUtil.flash(request, ok, ok ? "Profile updated successfully."
                                          : "Unable to update the profile.");
        ServletUtil.redirect(request, response, "/user/profile.jsp");
    }
}
