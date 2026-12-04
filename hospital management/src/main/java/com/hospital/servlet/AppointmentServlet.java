package com.hospital.servlet;

import java.io.IOException;
import java.time.LocalDate;

import com.hospital.dao.AppointmentDAO;
import com.hospital.model.Appointment;
import com.hospital.model.Patient;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

/**
 * Appointment operations.
 * Patient : book a new appointment, cancel an existing one.
 * Admin   : approve, complete, cancel or delete any appointment.
 */
@WebServlet("/AppointmentServlet")
public class AppointmentServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final AppointmentDAO dao = new AppointmentDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/user/my-appointments.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        String action = LoginServlet.safe(request.getParameter("action"));
        HttpSession session = request.getSession(true);

        switch (action) {
            case "book":
                book(request, response, session);
                return;
            case "status":
                int appointmentId = ServletUtil.parseInt(request.getParameter("appointmentId"));
                String status = LoginServlet.safe(request.getParameter("status"));
                boolean ok = dao.updateStatus(appointmentId, status);
                ServletUtil.flash(request, ok, ok ? "Appointment marked as " + status + "."
                                                  : "Unable to update the appointment.");
                redirectBack(request, response, session);
                return;
            case "cancel":
                cancel(request, response, session);
                return;
            case "delete":
                int id = ServletUtil.parseInt(request.getParameter("appointmentId"));
                boolean deleted = dao.deleteAppointment(id);
                ServletUtil.flash(request, deleted, deleted ? "Appointment deleted successfully."
                                                            : "Unable to delete the appointment.");
                redirectBack(request, response, session);
                return;
            default:
                ServletUtil.redirect(request, response, "/index.jsp");
        }
    }

    /** Patient books an appointment. */
    private void book(HttpServletRequest request, HttpServletResponse response, HttpSession session)
            throws IOException {

        Patient patient = (Patient) session.getAttribute("patient");
        if (patient == null) {
            ServletUtil.redirect(request, response, "/login.jsp");
            return;
        }

        int doctorId = ServletUtil.parseInt(request.getParameter("doctorId"));
        String date = LoginServlet.safe(request.getParameter("appointmentDate"));
        String time = LoginServlet.safe(request.getParameter("appointmentTime"));
        String reason = LoginServlet.safe(request.getParameter("reason"));

        if (doctorId <= 0 || date.isEmpty() || time.isEmpty()) {
            ServletUtil.flash(request, false, "Please choose the doctor, date and time slot.");
            ServletUtil.redirect(request, response, "/user/book-appointment.jsp");
            return;
        }

        try {
            if (LocalDate.parse(date).isBefore(LocalDate.now())) {
                ServletUtil.flash(request, false, "The appointment date cannot be in the past.");
                ServletUtil.redirect(request, response, "/user/book-appointment.jsp");
                return;
            }
        } catch (Exception e) {
            ServletUtil.flash(request, false, "Please select a valid appointment date.");
            ServletUtil.redirect(request, response, "/user/book-appointment.jsp");
            return;
        }

        Appointment appointment = new Appointment();
        appointment.setPatientId(patient.getPatientId());
        appointment.setDoctorId(doctorId);
        appointment.setAppointmentDate(date);
        appointment.setAppointmentTime(time);
        appointment.setReason(reason);
        appointment.setStatus("Pending");

        boolean ok = dao.bookAppointment(appointment) > 0;
        ServletUtil.flash(request, ok, ok
                ? "Appointment request submitted. You will be informed once the admin approves it."
                : "Unable to book the appointment. Please try again.");
        ServletUtil.redirect(request, response, "/user/my-appointments.jsp");
    }

    /** Patient cancels one of his own appointments. */
    private void cancel(HttpServletRequest request, HttpServletResponse response, HttpSession session)
            throws IOException {

        Patient patient = (Patient) session.getAttribute("patient");
        int appointmentId = ServletUtil.parseInt(request.getParameter("appointmentId"));

        Appointment appointment = dao.getAppointmentById(appointmentId);
        if (patient == null || appointment == null || appointment.getPatientId() != patient.getPatientId()) {
            ServletUtil.flash(request, false, "You are not allowed to cancel that appointment.");
            redirectBack(request, response, session);
            return;
        }

        boolean ok = dao.updateStatus(appointmentId, "Cancelled");
        ServletUtil.flash(request, ok, ok ? "Your appointment has been cancelled."
                                          : "Unable to cancel the appointment.");
        redirectBack(request, response, session);
    }

    private void redirectBack(HttpServletRequest request, HttpServletResponse response, HttpSession session)
            throws IOException {
        if (session.getAttribute("admin") != null) {
            ServletUtil.redirect(request, response, "/admin/appointments.jsp");
        } else {
            ServletUtil.redirect(request, response, "/user/my-appointments.jsp");
        }
    }
}
