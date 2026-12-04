<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.hospital.dao.DepartmentDAO" %>
<%@ page import="com.hospital.model.Department" %>
<%
    String pageTitle = "Departments";
    List<Department> departmentList = new DepartmentDAO().getAllDepartments();
%>
<%@ include file="/includes/public-header.jsp" %>

<section class="section">
    <div class="container">
        <div class="section-title">
            <h2>Hospital Departments</h2>
            <p>Specialised care delivered by dedicated teams of doctors and nurses</p>
            <div class="bar"></div>
        </div>

        <% if (departmentList.isEmpty()) { %>
            <div class="card"><div class="empty-state">
                <div class="big">&#10010;</div>
                <h3>No departments available</h3>
                <p>Departments added by the administrator will be listed here.</p>
            </div></div>
        <% } else { %>
            <div class="grid grid-3">
                <% for (Department d : departmentList) { %>
                <div class="card dept-card">
                    <div class="card-body">
                        <div class="dept-icon"><%= d.getDeptName().substring(0, 1) %></div>
                        <h3><%= d.getDeptName() %></h3>
                        <p><%= d.getDescription() == null ? "" : d.getDescription() %></p>
                        <div class="flex between center mt-10">
                            <span class="text-muted"><%= d.getDoctorCount() %> Doctors</span>
                            <a class="btn btn-sm" href="<%= ctx %>/doctors.jsp?deptId=<%= d.getDeptId() %>">View Doctors</a>
                        </div>
                    </div>
                </div>
                <% } %>
            </div>
        <% } %>
    </div>
</section>

<%@ include file="/includes/public-footer.jsp" %>
