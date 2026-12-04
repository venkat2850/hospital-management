<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.hospital.dao.DoctorDAO" %>
<%@ page import="com.hospital.dao.PatientDAO" %>
<%@ page import="com.hospital.dao.DepartmentDAO" %>
<%@ page import="com.hospital.dao.AppointmentDAO" %>
<%@ page import="com.hospital.dao.ContactDAO" %>
<%@ page import="com.hospital.model.Appointment" %>
<%
    String pageTitle = "Dashboard";
    String activePage = "dashboard";

    DoctorDAO doctorDAO = new DoctorDAO();
    PatientDAO patientDAO = new PatientDAO();
    DepartmentDAO deptDAO = new DepartmentDAO();
    AppointmentDAO appointmentDAO = new AppointmentDAO();
    ContactDAO contactDAO = new ContactDAO();

    List<Appointment> recentAppointments = appointmentDAO.getRecentAppointments(6);
%>
<%@ include file="/includes/admin-header.jsp" %>

<div class="page-head">
    <div>
        <h1>Hospital Overview</h1>
        <p>Summary of doctors, patients and appointments</p>
    </div>
    <div class="toolbar">
        <a class="btn btn-outline" href="<%= ctx %>/admin/doctors.jsp">Manage Doctors</a>
        <a class="btn" href="<%= ctx %>/admin/appointments.jsp">All Appointments</a>
    </div>
</div>

<div class="mini-stats">
    <div class="mini-stat">
        <div class="lbl">Total Doctors</div>
        <div class="val"><%= doctorDAO.countDoctors() %></div>
        <div class="accent"></div>
    </div>
    <div class="mini-stat">
        <div class="lbl">Registered Patients</div>
        <div class="val"><%= patientDAO.countPatients() %></div>
        <div class="accent"></div>
    </div>
    <div class="mini-stat">
        <div class="lbl">Total Appointments</div>
        <div class="val"><%= appointmentDAO.countAppointments() %></div>
        <div class="accent"></div>
    </div>
    <div class="mini-stat">
        <div class="lbl">Appointments Today</div>
        <div class="val"><%= appointmentDAO.countTodayAppointments() %></div>
        <div class="accent"></div>
    </div>
</div>

<div class="mini-stats">
    <div class="mini-stat">
        <div class="lbl">Pending Requests</div>
        <div class="val"><%= appointmentDAO.countByStatus("Pending") %></div>
        <div class="accent"></div>
    </div>
    <div class="mini-stat">
        <div class="lbl">Approved</div>
        <div class="val"><%= appointmentDAO.countByStatus("Approved") %></div>
        <div class="accent"></div>
    </div>
    <div class="mini-stat">
        <div class="lbl">Departments</div>
        <div class="val"><%= deptDAO.countDepartments() %></div>
        <div class="accent"></div>
    </div>
    <div class="mini-stat">
        <div class="lbl">Contact Messages</div>
        <div class="val"><%= contactDAO.countMessages() %></div>
        <div class="accent"></div>
    </div>
</div>

<div class="card">
    <div class="card-head">
        <div>
            <h3>Recent Appointments</h3>
            <p>Latest six appointment requests in the system</p>
        </div>
        <a class="btn btn-sm btn-ghost" href="<%= ctx %>/admin/appointments.jsp">View All</a>
    </div>
    <div class="table-wrap">
        <table class="data">
            <thead>
            <tr>
                <th>#</th>
                <th>Patient</th>
                <th>Doctor</th>
                <th>Department</th>
                <th>Date</th>
                <th>Time</th>
                <th>Status</th>
            </tr>
            </thead>
            <tbody>
            <% if (recentAppointments.isEmpty()) { %>
                <tr><td colspan="7">
                    <div class="empty-state"><h3>No appointments yet</h3>
                        <p>New bookings will appear here.</p></div>
                </td></tr>
            <% } else {
                   for (Appointment a : recentAppointments) {
                       String st = a.getStatus() == null ? "Pending" : a.getStatus();
                       String badge = "badge-pending";
                       if ("Approved".equals(st)) { badge = "badge-approved"; }
                       else if ("Completed".equals(st)) { badge = "badge-completed"; }
                       else if ("Cancelled".equals(st)) { badge = "badge-cancelled"; }
            %>
                <tr>
                    <td>#<%= a.getAppointmentId() %></td>
                    <td><b><%= a.getPatientName() %></b></td>
                    <td><%= a.getDoctorName() %></td>
                    <td><%= a.getDeptName() == null ? "-" : a.getDeptName() %></td>
                    <td><%= a.getAppointmentDate() %></td>
                    <td><%= a.getAppointmentTime() %></td>
                    <td><span class="badge <%= badge %>"><%= st %></span></td>
                </tr>
            <%     }
               } %>
            </tbody>
        </table>
    </div>
</div>

<%@ include file="/includes/admin-footer.jsp" %>
