<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.hospital.dao.AppointmentDAO" %>
<%@ page import="com.hospital.model.Appointment" %>
<%@ page import="com.hospital.model.Patient" %>
<%
    String pageTitle = "My Appointments";
    String activePage = "appointments";

    Patient me = (Patient) session.getAttribute("patient");
    List<Appointment> appointmentList =
            new AppointmentDAO().getAppointmentsByPatient(me.getPatientId());
%>
<%@ include file="/includes/user-header.jsp" %>

<div class="page-head">
    <div>
        <h1>My Appointments</h1>
        <p>Track the status of every appointment you have booked</p>
    </div>
    <a class="btn" href="<%= ctx %>/user/book-appointment.jsp">+ Book New Appointment</a>
</div>

<div class="card">
    <div class="card-head">
        <div>
            <h3>Appointment History</h3>
            <p><%= appointmentList.size() %> record(s)</p>
        </div>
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
                <th>Reason</th>
                <th>Fee</th>
                <th>Status</th>
                <th>Action</th>
            </tr>
            </thead>
            <tbody>
            <% if (appointmentList.isEmpty()) { %>
                <tr><td colspan="9">
                    <div class="empty-state">
                        <h3>You have not booked any appointment yet</h3>
                        <p>Book your first appointment to see it here.</p>
                    </div>
                </td></tr>
            <% } else {
                   for (Appointment a : appointmentList) {
                       String st = a.getStatus() == null ? "Pending" : a.getStatus();
                       String badge = "badge-pending";
                       if ("Approved".equals(st)) { badge = "badge-approved"; }
                       else if ("Completed".equals(st)) { badge = "badge-completed"; }
                       else if ("Cancelled".equals(st)) { badge = "badge-cancelled"; }
            %>
                <tr>
                    <td>#<%= a.getAppointmentId() %></td>
                    <td><b><%= a.getDoctorName() %></b><br>
                        <span class="text-muted" style="font-size:13px;">
                            <%= a.getSpecialization() == null ? "" : a.getSpecialization() %></span>
                    </td>
                    <td><%= a.getDeptName() == null ? "-" : a.getDeptName() %></td>
                    <td><%= a.getAppointmentDate() %></td>
                    <td><%= a.getAppointmentTime() %></td>
                    <td style="max-width:180px;"><%= a.getReason() == null ? "-" : a.getReason() %></td>
                    <td>&#8377; <%= (int) a.getConsultationFee() %></td>
                    <td><span class="badge <%= badge %>"><%= st %></span></td>
                    <td>
                        <% if (!"Cancelled".equals(st) && !"Completed".equals(st)) { %>
                            <form action="<%= ctx %>/AppointmentServlet" method="post"
                                  data-confirm="Cancel this appointment?">
                                <input type="hidden" name="action" value="cancel">
                                <input type="hidden" name="appointmentId" value="<%= a.getAppointmentId() %>">
                                <button class="btn btn-sm btn-danger" type="submit">Cancel</button>
                            </form>
                        <% } else { %>
                            <span class="text-muted">&mdash;</span>
                        <% } %>
                    </td>
                </tr>
            <%     }
               } %>
            </tbody>
        </table>
    </div>
</div>

<%@ include file="/includes/user-footer.jsp" %>
