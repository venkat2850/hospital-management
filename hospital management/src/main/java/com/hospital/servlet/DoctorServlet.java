package com.hospital.servlet;

import java.io.IOException;

import com.hospital.dao.DoctorDAO;
import com.hospital.model.Doctor;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

/** Admin actions for doctors : add, update and delete. */
@WebServlet("/DoctorServlet")
public class DoctorServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final DoctorDAO dao = new DoctorDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/admin/doctors.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String action = LoginServlet.safe(request.getParameter("action"));

        if ("delete".equals(action)) {
            int doctorId = ServletUtil.parseInt(request.getParameter("doctorId"));
            boolean ok = dao.deleteDoctor(doctorId);
            ServletUtil.flash(request, ok, ok ? "Doctor removed successfully."
                                              : "Unable to remove the doctor.");
            ServletUtil.redirect(request, response, "/admin/doctors.jsp");
            return;
        }

        String doctorName = LoginServlet.safe(request.getParameter("doctorName"));
        int deptId = ServletUtil.parseInt(request.getParameter("deptId"));

        if (doctorName.isEmpty()) {
            ServletUtil.flash(request, false, "Doctor name is required.");
            ServletUtil.redirect(request, response, "/admin/doctors.jsp");
            return;
        }
        if (deptId <= 0) {
            ServletUtil.flash(request, false, "Please select a department for the doctor.");
            ServletUtil.redirect(request, response, "/admin/doctors.jsp");
            return;
        }

        Doctor doc = new Doctor();
        doc.setDoctorName(doctorName);
        doc.setDeptId(deptId);
        doc.setSpecialization(LoginServlet.safe(request.getParameter("specialization")));
        doc.setEmail(LoginServlet.safe(request.getParameter("email")));
        doc.setPhone(LoginServlet.safe(request.getParameter("phone")));
        doc.setExperience(ServletUtil.parseInt(request.getParameter("experience")));
        doc.setConsultationFee(ServletUtil.parseDouble(request.getParameter("consultationFee")));
        doc.setAvailableDays(LoginServlet.safe(request.getParameter("availableDays")));

        boolean ok;
        String message;

        if ("update".equals(action)) {
            doc.setDoctorId(ServletUtil.parseInt(request.getParameter("doctorId")));
            ok = dao.updateDoctor(doc);
            message = ok ? "Doctor details updated successfully."
                         : "Unable to update the doctor.";
        } else {
            ok = dao.addDoctor(doc) > 0;
            message = ok ? "New doctor added successfully."
                         : "Unable to add the doctor.";
        }

        ServletUtil.flash(request, ok, message);
        ServletUtil.redirect(request, response, "/admin/doctors.jsp");
    }
}
