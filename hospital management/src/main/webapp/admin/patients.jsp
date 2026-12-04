<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.hospital.dao.PatientDAO" %>
<%@ page import="com.hospital.model.Patient" %>
<%
    String pageTitle = "Patients";
    String activePage = "patients";

    PatientDAO patientDAO = new PatientDAO();
    String keyword = request.getParameter("keyword");
    List<Patient> patientList = (keyword != null && !keyword.trim().isEmpty())
            ? patientDAO.searchPatients(keyword.trim())
            : patientDAO.getAllPatients();
%>
<%@ include file="/includes/admin-header.jsp" %>

<div class="page-head">
    <div>
        <h1>Registered Patients</h1>
        <p>All patient accounts created through the registration page</p>
    </div>
    <form method="get" action="<%= ctx %>/admin/patients.jsp" class="toolbar">
        <input class="form-control" type="text" name="keyword"
               value="<%= keyword == null ? "" : keyword %>" placeholder="Search name / email / phone">
        <button class="btn btn-ghost" type="submit">Search</button>
        <a class="btn btn-ghost" href="<%= ctx %>/admin/patients.jsp">Reset</a>
    </form>
</div>

<div class="card">
    <div class="card-head">
        <div>
            <h3>Patient List</h3>
            <p><%= patientList.size() %> patient(s) found</p>
        </div>
    </div>
    <div class="table-wrap">
        <table class="data">
            <thead>
            <tr>
                <th>#</th>
                <th>Patient</th>
                <th>Email</th>
                <th>Phone</th>
                <th>Gender</th>
                <th>Age</th>
                <th>Address</th>
                <th>Registered On</th>
                <th>Actions</th>
            </tr>
            </thead>
            <tbody>
            <% if (patientList.isEmpty()) { %>
                <tr><td colspan="9">
                    <div class="empty-state"><h3>No patients found</h3>
                        <p>Patients who register on the website will be listed here.</p></div>
                </td></tr>
            <% } else {
                   for (Patient p : patientList) { %>
                <tr>
                    <td><%= p.getPatientId() %></td>
                    <td><b><%= p.getFullName() %></b></td>
                    <td><%= p.getEmail() %></td>
                    <td><%= p.getPhone() == null ? "-" : p.getPhone() %></td>
                    <td><%= p.getGender() == null ? "-" : p.getGender() %></td>
                    <td><%= p.getAge() %></td>
                    <td><%= p.getAddress() == null ? "-" : p.getAddress() %></td>
                    <td><%= p.getCreatedAt() %></td>
                    <td>
                        <div class="actions">
                            <form action="<%= ctx %>/PatientServlet" method="post" style="display:inline;"
                                  data-confirm="Delete patient <%= p.getFullName() %>? All appointments of this patient will also be deleted.">
                                <input type="hidden" name="action" value="delete">
                                <input type="hidden" name="patientId" value="<%= p.getPatientId() %>">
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
