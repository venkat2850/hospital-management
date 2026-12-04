<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.hospital.dao.DepartmentDAO" %>
<%@ page import="com.hospital.dao.DoctorDAO" %>
<%@ page import="com.hospital.model.Department" %>
<%@ page import="com.hospital.model.Doctor" %>
<%@ page import="com.hospital.model.Patient" %>
<%
    String pageTitle = "Book Appointment";
    String activePage = "book";

    Patient me = (Patient) session.getAttribute("patient");
    DepartmentDAO deptDAO = new DepartmentDAO();
    DoctorDAO doctorDAO = new DoctorDAO();

    List<Department> departmentList = deptDAO.getAllDepartments();
    List<Doctor> doctorList = doctorDAO.getAllDoctors();

    int preSelect = 0;
    try { preSelect = Integer.parseInt(request.getParameter("doctorId")); }
    catch (Exception e) { preSelect = 0; }

    String[] slots = {
        "09:00 AM", "09:30 AM", "10:00 AM", "10:30 AM", "11:00 AM", "11:30 AM",
        "12:00 PM", "12:30 PM", "02:00 PM", "02:30 PM", "03:00 PM", "03:30 PM",
        "04:00 PM", "04:30 PM", "05:00 PM", "05:30 PM", "06:00 PM", "06:30 PM",
        "07:00 PM", "07:30 PM"
    };
%>
<%@ include file="/includes/user-header.jsp" %>

<div class="page-head">
    <div>
        <h1>Book an Appointment</h1>
        <p>Choose a department, doctor and a convenient time slot</p>
    </div>
    <a class="btn btn-ghost" href="<%= ctx %>/user/my-appointments.jsp">My Appointments</a>
</div>

<div class="grid grid-2">
    <div class="card">
        <div class="card-head"><h3>Appointment Details</h3></div>
        <div class="card-body">
            <form action="<%= ctx %>/AppointmentServlet" method="post" data-validate="true">
                <input type="hidden" name="action" value="book">

                <div class="form-group">
                    <label for="deptFilter">Department</label>
                    <select class="form-control" id="deptFilter">
                        <option value="">All Departments</option>
                        <% for (Department d : departmentList) { %>
                            <option value="<%= d.getDeptId() %>"><%= d.getDeptName() %></option>
                        <% } %>
                    </select>
                    <div class="form-hint">Selecting a department filters the doctor list below.</div>
                </div>

                <div class="form-group">
                    <label for="doctorSelect">Doctor *</label>
                    <select class="form-control" id="doctorSelect" name="doctorId" required>
                        <option value="">-- Select Doctor --</option>
                        <% for (Doctor doc : doctorList) { %>
                            <option value="<%= doc.getDoctorId() %>" data-dept="<%= doc.getDeptId() %>"
                                    <%= preSelect == doc.getDoctorId() ? "selected" : "" %>>
                                <%= doc.getDoctorName() %> -
                                <%= doc.getSpecialization() == null ? "" : doc.getSpecialization() %>
                                (&#8377; <%= (int) doc.getConsultationFee() %>)
                            </option>
                        <% } %>
                    </select>
                </div>

                <div class="form-grid">
                    <div class="form-group">
                        <label for="appointmentDate">Appointment Date *</label>
                        <input class="form-control" type="date" id="appointmentDate" name="appointmentDate" required>
                    </div>
                    <div class="form-group">
                        <label for="appointmentTime">Time Slot *</label>
                        <select class="form-control" id="appointmentTime" name="appointmentTime" required>
                            <option value="">-- Select Slot --</option>
                            <% for (String s : slots) { %>
                                <option value="<%= s %>"><%= s %></option>
                            <% } %>
                        </select>
                    </div>
                </div>

                <div class="form-group">
                    <label for="reason">Reason / Symptoms</label>
                    <textarea class="form-control" id="reason" name="reason"
                              placeholder="Briefly describe your problem (optional)"></textarea>
                </div>

                <button class="btn" type="submit">Submit Appointment Request</button>
            </form>
        </div>
    </div>

    <div>
        <div class="card">
            <div class="card-head"><h3>Patient Information</h3></div>
            <div class="card-body">
                <ul class="meta-list">
                    <li><span>Name</span><span><%= me.getFullName() %></span></li>
                    <li><span>Email</span><span><%= me.getEmail() %></span></li>
                    <li><span>Phone</span><span><%= me.getPhone() == null || me.getPhone().isEmpty() ? "-" : me.getPhone() %></span></li>
                    <li><span>Age / Gender</span><span><%= me.getAge() %> / <%= me.getGender() %></span></li>
                </ul>
                <a class="btn btn-sm btn-ghost mt-20" href="<%= ctx %>/user/profile.jsp">Update My Details</a>
            </div>
        </div>

        <div class="card mt-20">
            <div class="card-head"><h3>How It Works</h3></div>
            <div class="card-body">
                <ul class="meta-list">
                    <li><span>Step 1</span><span>Select department &amp; doctor</span></li>
                    <li><span>Step 2</span><span>Pick a date and time slot</span></li>
                    <li><span>Step 3</span><span>Submit the request</span></li>
                    <li><span>Step 4</span><span>Admin approves your visit</span></li>
                </ul>
                <div class="pill-note mt-20" style="margin-bottom:0;">
                    Your request status will show as <b>Pending</b> until the hospital admin approves it.
                </div>
            </div>
        </div>
    </div>
</div>

<%@ include file="/includes/user-footer.jsp" %>
