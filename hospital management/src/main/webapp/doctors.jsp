<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.hospital.dao.DoctorDAO" %>
<%@ page import="com.hospital.dao.DepartmentDAO" %>
<%@ page import="com.hospital.model.Doctor" %>
<%@ page import="com.hospital.model.Department" %>
<%
    String pageTitle = "Our Doctors";

    DoctorDAO doctorDAO = new DoctorDAO();
    DepartmentDAO deptDAO = new DepartmentDAO();

    String keyword = request.getParameter("keyword");
    String deptIdText = request.getParameter("deptId");
    int selectedDept = 0;
    try { selectedDept = Integer.parseInt(deptIdText == null ? "0" : deptIdText.trim()); }
    catch (Exception e) { selectedDept = 0; }

    List<Doctor> doctorList;
    if (keyword != null && !keyword.trim().isEmpty()) {
        doctorList = doctorDAO.searchDoctors(keyword.trim());
    } else if (selectedDept > 0) {
        doctorList = doctorDAO.getDoctorsByDepartment(selectedDept);
    } else {
        doctorList = doctorDAO.getAllDoctors();
    }

    List<Department> departmentList = deptDAO.getAllDepartments();
%>
<%@ include file="/includes/public-header.jsp" %>

<section class="section">
    <div class="container">
        <div class="section-title">
            <h2>Our Doctors</h2>
            <p>Search by doctor name, specialisation or department</p>
            <div class="bar"></div>
        </div>

        <div class="card" style="margin-bottom:26px;">
            <div class="card-body">
                <form method="get" action="<%= ctx %>/doctors.jsp" class="flex gap-10" style="flex-wrap:wrap;">
                    <input class="form-control" style="flex:1;min-width:220px;" type="text" name="keyword"
                           value="<%= keyword == null ? "" : keyword %>"
                           placeholder="Doctor name or specialisation">
                    <select class="form-control" style="min-width:220px;" name="deptId">
                        <option value="0">All Departments</option>
                        <% for (Department d : departmentList) { %>
                            <option value="<%= d.getDeptId() %>" <%= selectedDept == d.getDeptId() ? "selected" : "" %>>
                                <%= d.getDeptName() %>
                            </option>
                        <% } %>
                    </select>
                    <button class="btn" type="submit">Search</button>
                    <a class="btn btn-ghost" href="<%= ctx %>/doctors.jsp">Reset</a>
                </form>
            </div>
        </div>

        <% if (doctorList.isEmpty()) { %>
            <div class="card"><div class="empty-state">
                <div class="big">&#10010;</div>
                <h3>No doctors found</h3>
                <p>Please try a different name or department.</p>
            </div></div>
        <% } else { %>
            <div class="grid grid-3">
                <% for (Doctor doc : doctorList) {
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
                            <li><span>Contact</span><span><%= doc.getPhone() == null ? "-" : doc.getPhone() %></span></li>
                        </ul>
                        <a class="btn btn-block mt-10"
                           href="<%= ctx %>/user/book-appointment.jsp?doctorId=<%= doc.getDoctorId() %>">Book Appointment</a>
                    </div>
                </div>
                <% } %>
            </div>
        <% } %>
    </div>
</section>

<%@ include file="/includes/public-footer.jsp" %>
