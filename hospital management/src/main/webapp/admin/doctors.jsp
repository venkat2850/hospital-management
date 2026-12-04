<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.hospital.dao.DoctorDAO" %>
<%@ page import="com.hospital.dao.DepartmentDAO" %>
<%@ page import="com.hospital.model.Doctor" %>
<%@ page import="com.hospital.model.Department" %>
<%
    String pageTitle = "Doctors";
    String activePage = "doctors";

    DoctorDAO doctorDAO = new DoctorDAO();
    DepartmentDAO deptDAO = new DepartmentDAO();

    String keyword = request.getParameter("keyword");
    List<Doctor> doctorList = (keyword != null && !keyword.trim().isEmpty())
            ? doctorDAO.searchDoctors(keyword.trim())
            : doctorDAO.getAllDoctors();
    List<Department> departmentList = deptDAO.getAllDepartments();
%>
<%@ include file="/includes/admin-header.jsp" %>

<div class="page-head">
    <div>
        <h1>Doctor Management</h1>
        <p>Add new doctors, update their details or remove them from the hospital</p>
    </div>
    <div class="toolbar">
        <form method="get" action="<%= ctx %>/admin/doctors.jsp" class="flex gap-10">
            <input class="form-control" type="text" name="keyword"
                   value="<%= keyword == null ? "" : keyword %>" placeholder="Search doctor / specialisation">
            <button class="btn btn-ghost" type="submit">Search</button>
        </form>
        <button class="btn" type="button" onclick="showDoctorForm()">+ Add Doctor</button>
    </div>
</div>

<!-- ===================== Add / Edit form ===================== -->
<div class="card" id="doctorFormPanel" style="<%= request.getParameter("action") == null ? "display:none;" : "display:block;" %>">
    <div class="card-head">
        <h3 id="doctorFormTitle">Add New Doctor</h3>
        <button class="btn btn-sm btn-ghost" type="button" onclick="resetDoctorForm()">Close</button>
    </div>
    <div class="card-body">
        <form id="doctorForm" action="<%= ctx %>/DoctorServlet" method="post" data-validate="true">
            <input type="hidden" name="action" id="doctorAction" value="add">
            <input type="hidden" name="doctorId" id="doctorId" value="0">

            <div class="form-grid">
                <div class="form-group">
                    <label for="doctorName">Doctor Name *</label>
                    <input class="form-control" type="text" id="doctorName" name="doctorName"
                           placeholder="e.g. Dr. Ramesh Babu" required>
                </div>
                <div class="form-group">
                    <label for="deptId">Department *</label>
                    <select class="form-control" id="deptId" name="deptId" required>
                        <option value="">-- Select Department --</option>
                        <% for (Department d : departmentList) { %>
                            <option value="<%= d.getDeptId() %>"><%= d.getDeptName() %></option>
                        <% } %>
                    </select>
                </div>
                <div class="form-group">
                    <label for="specialization">Specialisation</label>
                    <input class="form-control" type="text" id="specialization" name="specialization"
                           placeholder="e.g. Cardiologist">
                </div>
                <div class="form-group">
                    <label for="doctorEmail">Email</label>
                    <input class="form-control" type="email" id="doctorEmail" name="email"
                           placeholder="doctor@medicare.com">
                </div>
                <div class="form-group">
                    <label for="doctorPhone">Phone</label>
                    <input class="form-control" type="text" id="doctorPhone" name="phone"
                           placeholder="9000000000" maxlength="15">
                </div>
                <div class="form-group">
                    <label for="experience">Experience (years)</label>
                    <input class="form-control" type="number" id="experience" name="experience"
                           min="0" max="60" value="0">
                </div>
                <div class="form-group">
                    <label for="consultationFee">Consultation Fee (&#8377;)</label>
                    <input class="form-control" type="number" id="consultationFee" name="consultationFee"
                           min="0" step="50" value="0">
                </div>
                <div class="form-group">
                    <label for="availableDays">Available Days</label>
                    <input class="form-control" type="text" id="availableDays" name="availableDays"
                           placeholder="e.g. Mon, Wed, Fri">
                </div>
            </div>

            <button class="btn" type="submit">Save Doctor</button>
            <button class="btn btn-ghost" type="button" onclick="resetDoctorForm()">Cancel</button>
        </form>
    </div>
</div>

<!-- ===================== Doctors table ===================== -->
<div class="card">
    <div class="card-head">
        <div>
            <h3>All Doctors</h3>
            <p><%= doctorList.size() %> doctor(s) found</p>
        </div>
    </div>
    <div class="table-wrap">
        <table class="data">
            <thead>
            <tr>
                <th>#</th>
                <th>Doctor</th>
                <th>Department</th>
                <th>Specialisation</th>
                <th>Experience</th>
                <th>Fee</th>
                <th>Contact</th>
                <th>Available</th>
                <th>Actions</th>
            </tr>
            </thead>
            <tbody>
            <% if (doctorList.isEmpty()) { %>
                <tr><td colspan="9">
                    <div class="empty-state"><h3>No doctors found</h3>
                        <p>Use the "Add Doctor" button to create the first record.</p></div>
                </td></tr>
            <% } else {
                   for (Doctor doc : doctorList) { %>
                <tr>
                    <td><%= doc.getDoctorId() %></td>
                    <td><b><%= doc.getDoctorName() %></b></td>
                    <td><%= doc.getDeptName() == null ? "-" : doc.getDeptName() %></td>
                    <td><%= doc.getSpecialization() == null ? "-" : doc.getSpecialization() %></td>
                    <td><%= doc.getExperience() %> yrs</td>
                    <td>&#8377; <%= (int) doc.getConsultationFee() %></td>
                    <td><%= doc.getPhone() == null ? "-" : doc.getPhone() %></td>
                    <td><%= doc.getAvailableDays() == null ? "-" : doc.getAvailableDays() %></td>
                    <td>
                        <div class="actions">
                            <button class="btn btn-sm btn-ghost" type="button"
                                    data-id="<%= doc.getDoctorId() %>"
                                    data-name="<%= doc.getDoctorName() %>"
                                    data-dept="<%= doc.getDeptId() %>"
                                    data-spec="<%= doc.getSpecialization() == null ? "" : doc.getSpecialization() %>"
                                    data-email="<%= doc.getEmail() == null ? "" : doc.getEmail() %>"
                                    data-phone="<%= doc.getPhone() == null ? "" : doc.getPhone() %>"
                                    data-exp="<%= doc.getExperience() %>"
                                    data-fee="<%= (int) doc.getConsultationFee() %>"
                                    data-days="<%= doc.getAvailableDays() == null ? "" : doc.getAvailableDays() %>"
                                    onclick="editDoctor(this)">Edit</button>

                            <form action="<%= ctx %>/DoctorServlet" method="post" style="display:inline;"
                                  data-confirm="Remove doctor <%= doc.getDoctorName() %>? All appointments of this doctor will also be deleted.">
                                <input type="hidden" name="action" value="delete">
                                <input type="hidden" name="doctorId" value="<%= doc.getDoctorId() %>">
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
