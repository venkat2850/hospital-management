<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.hospital.dao.AppointmentDAO" %>
<%@ page import="com.hospital.model.Appointment" %>
<%
    String pageTitle = "Appointments";
    String activePage = "appointments";

    AppointmentDAO appointmentDAO = new AppointmentDAO();
    String keyword = request.getParameter("keyword");
    List<Appointment> appointmentList = (keyword != null && !keyword.trim().isEmpty())
            ? appointmentDAO.searchAppointments(keyword.trim())
            : appointmentDAO.getAllAppointments();
%>
<%@ include file="/includes/admin-header.jsp" %>

<div class="page-head">
    <div>
        <h1>Appointment Management</h1>
        <p>Approve, complete, cancel or delete patient appointments</p>
    </div>
    <form method="get" action="<%= ctx %>/admin/appointments.jsp" class="toolbar">
        <input class="form-control" type="text" name="keyword"
               value="<%= keyword == null ? "" : keyword %>" placeholder="Search patient / doctor / status">
        <button class="btn btn-ghost" type="submit">Search</button>
        <a class="btn btn-ghost" href="<%= ctx %>/admin/appointments.jsp">Reset</a>
    </form>
</div>

<div class="card">
    <div class="card-head">
        <div>
            <h3>All Appointments</h3>
            <p><%= appointmentList.size() %> appointment(s) found</p>
        </div>
    </div>
    <div class="table-wrap">
        <table class="data">
            <thead>
            <tr>
                <th>#</th>
                <th>Patient</th>
                <th>Doctor</th>
                <th>Department</th>
                <th>Date / Time</th>
                <th>Reason</th>
                <th>Status</th>
                <th>Actions</th>
            </tr>
            </thead>
            <tbody>
            <% if (appointmentList.isEmpty()) { %>
                <tr><td colspan="8">
                    <div class="empty-state"><h3>No appointments found</h3>
                        <p>Appointments booked by patients will be listed here.</p></div>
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
                    <td>
                        <b><%= a.getPatientName() %></b><br>
                        <span class="text-muted" style="font-size:13px;">
                            <%= a.getPatientEmail() %><%= a.getPatientPhone() == null ? "" : " | " + a.getPatientPhone() %>
                        </span>
                    </td>
                    <td><%= a.getDoctorName() %><br>
                        <span class="text-muted" style="font-size:13px;">
                            <%= a.getSpecialization() == null ? "" : a.getSpecialization() %></span>
                    </td>
                    <td><%= a.getDeptName() == null ? "-" : a.getDeptName() %></td>
                    <td><%= a.getAppointmentDate() %><br>
                        <span class="text-muted" style="font-size:13px;"><%= a.getAppointmentTime() %></span>
                    </td>
                    <td style="max-width:200px;"><%= a.getReason() == null ? "-" : a.getReason() %></td>
                    <td><span class="badge <%= badge %>"><%= st %></span></td>
                    <td>
                        <div class="actions">
                            <% if (!"Approved".equals(st) && !"Completed".equals(st) && !"Cancelled".equals(st)) { %>
                                <form action="<%= ctx %>/AppointmentServlet" method="post" style="display:inline;">
                                    <input type="hidden" name="action" value="status">
                                    <input type="hidden" name="status" value="Approved">
                                    <input type="hidden" name="appointmentId" value="<%= a.getAppointmentId() %>">
                                    <button class="btn btn-sm btn-success" type="submit">Approve</button>
                                </form>
                            <% } %>
                            <% if (!"Completed".equals(st) && !"Cancelled".equals(st)) { %>
                                <form action="<%= ctx %>/AppointmentServlet" method="post" style="display:inline;">
                                    <input type="hidden" name="action" value="status">
                                    <input type="hidden" name="status" value="Completed">
                                    <input type="hidden" name="appointmentId" value="<%= a.getAppointmentId() %>">
                                    <button class="btn btn-sm btn-ghost" type="submit">Complete</button>
                                </form>
                                <form action="<%= ctx %>/AppointmentServlet" method="post" style="display:inline;"
                                      data-confirm="Cancel this appointment?">
                                    <input type="hidden" name="action" value="status">
                                    <input type="hidden" name="status" value="Cancelled">
                                    <input type="hidden" name="appointmentId" value="<%= a.getAppointmentId() %>">
                                    <button class="btn btn-sm btn-warn" type="submit">Cancel</button>
                                </form>
                            <% } %>
                            <form action="<%= ctx %>/AppointmentServlet" method="post" style="display:inline;"
                                  data-confirm="Permanently delete this appointment?">
                                <input type="hidden" name="action" value="delete">
                                <input type="hidden" name="appointmentId" value="<%= a.getAppointmentId() %>">
                                <button class="btn btn-sm btn-danger" type="submit">Delete</button>
                            </form>
                        </div>
                    </td>
                </tr>
            <%     }
               } %>
            </tbody>
        </table>
    </div>
</div>

<%@ include file="/includes/admin-footer.jsp" %>
