<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.hospital.dao.AppointmentDAO" %>
<%@ page import="com.hospital.dao.DoctorDAO" %>
<%@ page import="com.hospital.model.Appointment" %>
<%@ page import="com.hospital.model.Patient" %>
<%
    String pageTitle = "Dashboard";
    String activePage = "dashboard";

    Patient me = (Patient) session.getAttribute("patient");
    AppointmentDAO appointmentDAO = new AppointmentDAO();
    DoctorDAO doctorDAO = new DoctorDAO();

    List<Appointment> myAppointments = appointmentDAO.getAppointmentsByPatient(me.getPatientId());

    int pending = 0, approved = 0, completed = 0, cancelled = 0;
    for (Appointment a : myAppointments) {
        String st = a.getStatus() == null ? "Pending" : a.getStatus();
        if ("Pending".equals(st)) { pending++; }
        else if ("Approved".equals(st)) { approved++; }
        else if ("Completed".equals(st)) { completed++; }
        else if ("Cancelled".equals(st)) { cancelled++; }
    }

    int shown = 0;
%>
<%@ include file="/includes/user-header.jsp" %>

<div class="page-head">
    <div>
        <h1>Welcome, <%= me.getFullName() %></h1>
        <p>Manage your appointments and personal details from here</p>
    </div>
    <div class="toolbar">
        <a class="btn btn-outline" href="<%= ctx %>/doctors.jsp">Find a Doctor</a>
        <a class="btn" href="<%= ctx %>/user/book-appointment.jsp">Book New Appointment</a>
    </div>
</div>

<div class="mini-stats">
    <div class="mini-stat">
        <div class="lbl">My Appointments</div>
        <div class="val"><%= myAppointments.size() %></div>
        <div class="accent"></div>
    </div>
    <div class="mini-stat">
        <div class="lbl">Pending</div>
        <div class="val"><%= pending %></div>
        <div class="accent"></div>
    </div>
    <div class="mini-stat">
        <div class="lbl">Approved</div>
        <div class="val"><%= approved %></div>
        <div class="accent"></div>
    </div>
    <div class="mini-stat">
        <div class="lbl">Completed</div>
        <div class="val"><%= completed %></div>
        <div class="accent"></div>
    </div>
</div>

<div class="grid grid-2">
    <div class="card">
        <div class="card-head">
            <div>
                <h3>My Profile</h3>
                <p>Registered patient details</p>
            </div>
            <a class="btn btn-sm btn-ghost" href="<%= ctx %>/user/profile.jsp">Edit</a>
        </div>
        <div class="card-body">
            <ul class="meta-list">
                <li><span>Patient ID</span><span>#<%= me.getPatientId() %></span></li>
                <li><span>Full Name</span><span><%= me.getFullName() %></span></li>
                <li><span>Email</span><span><%= me.getEmail() %></span></li>
                <li><span>Phone</span><span><%= me.getPhone() == null || me.getPhone().isEmpty() ? "-" : me.getPhone() %></span></li>
                <li><span>Gender</span><span><%= me.getGender() == null ? "-" : me.getGender() %></span></li>
                <li><span>Age</span><span><%= me.getAge() %></span></li>
                <li><span>Address</span><span><%= me.getAddress() == null || me.getAddress().isEmpty() ? "-" : me.getAddress() %></span></li>
            </ul>
        </div>
    </div>

    <div class="card">
        <div class="card-head"><h3>Quick Actions</h3></div>
        <div class="card-body">
            <p class="text-muted">Book an appointment with one of our <%= doctorDAO.countDoctors() %> specialist doctors.</p>
            <div class="grid" style="gap:10px;margin-top:16px;">
                <a class="btn btn-block" href="<%= ctx %>/user/book-appointment.jsp">Book an Appointment</a>
                <a class="btn btn-block btn-ghost" href="<%= ctx %>/user/my-appointments.jsp">View My Appointments</a>
                <a class="btn btn-block btn-ghost" href="<%= ctx %>/departments.jsp">Browse Departments</a>
            </div>
            <div class="pill-note mt-20" style="margin-bottom:0;">
                Cancelled appointments : <b><%= cancelled %></b>
            </div>
        </div>
    </div>
</div>

<div class="card mt-20">
    <div class="card-head">
        <div>
            <h3>Upcoming / Recent Appointments</h3>
            <p>Your latest five appointment records</p>
        </div>
        <a class="btn btn-sm btn-ghost" href="<%= ctx %>/user/my-appointments.jsp">View All</a>
    </div>
    <div class="table-wrap">
        <table class="data">
            <thead>
            <tr>
                <th>#</th>
                <th>Doctor</th>
                <th>Department</th>
                <th>Date</th>
                <th>Time</th>
                <th>Status</th>
            </tr>
            </thead>
            <tbody>
            <% boolean any = false;
               for (Appointment a : myAppointments) {
                   if (shown >= 5) { break; }
                   shown++;
                   any = true;
                   String st = a.getStatus() == null ? "Pending" : a.getStatus();
                   String badge = "badge-pending";
                   if ("Approved".equals(st)) { badge = "badge-approved"; }
                   else if ("Completed".equals(st)) { badge = "badge-completed"; }
                   else if ("Cancelled".equals(st)) { badge = "badge-cancelled"; }
            %>
                <tr>
                    <td>#<%= a.getAppointmentId() %></td>
                    <td><b><%= a.getDoctorName() %></b></td>
                    <td><%= a.getDeptName() == null ? "-" : a.getDeptName() %></td>
                    <td><%= a.getAppointmentDate() %></td>
                    <td><%= a.getAppointmentTime() %></td>
                    <td><span class="badge <%= badge %>"><%= st %></span></td>
                </tr>
            <% } %>
            <% if (!any) { %>
                <tr><td colspan="6">
                    <div class="empty-state">
                        <h3>No appointments yet</h3>
                        <p>Click "Book New Appointment" to schedule your first visit.</p>
                    </div>
                </td></tr>
            <% } %>
            </tbody>
        </table>
    </div>
</div>

<%@ include file="/includes/user-footer.jsp" %>
