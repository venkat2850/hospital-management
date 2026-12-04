<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.hospital.dao.DepartmentDAO" %>
<%@ page import="com.hospital.dao.DoctorDAO" %>
<%@ page import="com.hospital.dao.AppointmentDAO" %>
<%@ page import="com.hospital.dao.PatientDAO" %>
<%@ page import="com.hospital.model.Department" %>
<%@ page import="com.hospital.model.Doctor" %>
<%
    String pageTitle = "Home";

    DepartmentDAO deptDAO = new DepartmentDAO();
    DoctorDAO doctorDAO = new DoctorDAO();
    AppointmentDAO appointmentDAO = new AppointmentDAO();
    PatientDAO patientDAO = new PatientDAO();

    List<Department> departments = deptDAO.getAllDepartments();
    List<Doctor> doctors = doctorDAO.getAllDoctors();
    if (doctors.size() > 3) {
        doctors = doctors.subList(0, 3);
    }
%>
<%@ include file="/includes/public-header.jsp" %>

<!-- ============================ HERO ============================ -->
<section class="hero">
    <div class="container">
        <div class="hero-grid">
            <div>
                <h1>Your Health Is Our <span>First Priority</span></h1>
                <p>Book an appointment with our expert doctors, explore our speciality departments
                   and manage all your hospital visits from a single, simple dashboard.</p>
                <div class="hero-btns">
                    <a class="btn btn-light" href="<%= ctx %>/register.jsp">Book an Appointment</a>
                    <a class="btn btn-outline" style="color:#fff;border-color:#fff;"
                       href="<%= ctx %>/doctors.jsp">Find a Doctor</a>
                </div>
            </div>
            <div class="hero-card">
                <h3>Why patients choose MediCare</h3>
                <ul>
                    <li><b>&#10003;</b> Experienced &amp; certified specialists</li>
                    <li><b>&#10003;</b> 24 x 7 emergency and trauma care</li>
                    <li><b>&#10003;</b> Online appointment in a few clicks</li>
                    <li><b>&#10003;</b> Modern diagnostics and operation theatres</li>
                    <li><b>&#10003;</b> Transparent consultation fees</li>
                </ul>
            </div>
        </div>
    </div>
</section>

<!-- ============================ STATS ============================ -->
<section class="stats">
    <div class="container">
        <div class="stats-grid">
            <div class="stat-card">
                <div class="stat-icon">DR</div>
                <div><h3><%= doctorDAO.countDoctors() %></h3><p>Expert Doctors</p></div>
            </div>
            <div class="stat-card">
                <div class="stat-icon">DP</div>
                <div><h3><%= deptDAO.countDepartments() %></h3><p>Departments</p></div>
            </div>
            <div class="stat-card">
                <div class="stat-icon">PT</div>
                <div><h3><%= patientDAO.countPatients() %></h3><p>Registered Patients</p></div>
            </div>
            <div class="stat-card">
                <div class="stat-icon">AP</div>
                <div><h3><%= appointmentDAO.countAppointments() %></h3><p>Appointments</p></div>
            </div>
        </div>
    </div>
</section>

<!-- ========================= DEPARTMENTS ========================= -->
<section class="section">
    <div class="container">
        <div class="section-title">
            <h2>Our Speciality Departments</h2>
            <p>Comprehensive medical care under one roof</p>
            <div class="bar"></div>
        </div>

        <div class="grid grid-3">
            <% for (Department d : departments) { %>
            <div class="card dept-card">
                <div class="card-body">
                    <div class="dept-icon"><%= d.getDeptName().substring(0, 1) %></div>
                    <h3><%= d.getDeptName() %></h3>
                    <p><%= d.getDescription() == null ? "" : d.getDescription() %></p>
                    <div class="flex between center mt-10">
                        <span class="text-muted"><%= d.getDoctorCount() %> Doctors</span>
                        <a class="btn btn-sm btn-outline" href="<%= ctx %>/doctors.jsp?deptId=<%= d.getDeptId() %>">View</a>
                    </div>
                </div>
            </div>
            <% } %>
        </div>
    </div>
</section>

<!-- ========================== DOCTORS ========================== -->
<section class="section" style="background:#fff;">
    <div class="container">
        <div class="section-title">
            <h2>Meet Our Senior Doctors</h2>
            <p>Highly qualified specialists dedicated to your care</p>
            <div class="bar"></div>
        </div>

        <div class="grid grid-3">
            <% for (Doctor doc : doctors) {
                   String initial = doc.getDoctorName().replace("Dr.", "").trim().substring(0, 1); %>
            <div class="card doctor-card">
                <div class="card-body">
                    <div class="avatar"><%= initial %></div>
                    <h3><%= doc.getDoctorName() %></h3>
                    <div class="spec"><%= doc.getSpecialization() == null ? "" : doc.getSpecialization() %></div>
                    <ul class="meta-list">
                        <li><span>Department</span><span><%= doc.getDeptName() == null ? "-" : doc.getDeptName() %></span></li>
                        <li><span>Experience</span><span><%= doc.getExperience() %> Years</span></li>
                        <li><span>Consultation</span><span>&#8377; <%= (int) doc.getConsultationFee() %></span></li>
                        <li><span>Available</span><span><%= doc.getAvailableDays() == null ? "-" : doc.getAvailableDays() %></span></li>
                    </ul>
                    <a class="btn btn-block mt-10" href="<%= ctx %>/user/book-appointment.jsp?doctorId=<%= doc.getDoctorId() %>">Book Appointment</a>
                </div>
            </div>
            <% } %>
        </div>

        <div class="text-center mt-20">
            <a class="btn btn-outline" href="<%= ctx %>/doctors.jsp">View All Doctors</a>
        </div>
    </div>
</section>

<!-- ============================ CTA ============================ -->
<section class="section">
    <div class="container">
        <div class="card" style="background:linear-gradient(135deg,#101f38,#1f6feb);border:none;">
            <div class="card-body" style="display:flex;justify-content:space-between;align-items:center;gap:20px;flex-wrap:wrap;">
                <div style="color:#fff;">
                    <h2 style="font-size:26px;">Need medical help right now?</h2>
                    <p style="color:#d6e4ff;">Register with us and book your appointment online in less than a minute.</p>
                </div>
                <div class="flex gap-10">
                    <a class="btn btn-light" href="<%= ctx %>/register.jsp">Register Now</a>
                    <a class="btn btn-outline" style="color:#fff;border-color:#fff;" href="<%= ctx %>/contact.jsp">Contact Hospital</a>
                </div>
            </div>
        </div>
    </div>
</section>

<%@ include file="/includes/public-footer.jsp" %>
