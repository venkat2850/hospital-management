<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.hospital.dao.DepartmentDAO" %>
<%@ page import="com.hospital.model.Department" %>
<%
    String pageTitle = "Departments";
    String activePage = "departments";

    List<Department> departmentList = new DepartmentDAO().getAllDepartments();
%>
<%@ include file="/includes/admin-header.jsp" %>

<div class="page-head">
    <div>
        <h1>Department Management</h1>
        <p>Create the speciality departments of the hospital</p>
    </div>
    <button class="btn" type="button" onclick="showDepartmentForm()">+ Add Department</button>
</div>

<!-- ===================== Add / Edit form ===================== -->
<div class="card" id="deptFormPanel" style="display:none;">
    <div class="card-head">
        <h3 id="deptFormTitle">Add New Department</h3>
        <button class="btn btn-sm btn-ghost" type="button" onclick="resetDepartmentForm()">Close</button>
    </div>
    <div class="card-body">
        <form id="deptForm" action="<%= ctx %>/DepartmentServlet" method="post" data-validate="true">
            <input type="hidden" name="action" id="deptAction" value="add">
            <input type="hidden" name="deptId" id="deptId" value="0">

            <div class="form-grid">
                <div class="form-group">
                    <label for="deptName">Department Name *</label>
                    <input class="form-control" type="text" id="deptName" name="deptName"
                           placeholder="e.g. Cardiology" required>
                </div>
                <div class="form-group">
                    <label for="deptDescription">Description</label>
                    <input class="form-control" type="text" id="deptDescription" name="description"
                           placeholder="Short description of the department">
                </div>
            </div>

            <button class="btn" type="submit">Save Department</button>
            <button class="btn btn-ghost" type="button" onclick="resetDepartmentForm()">Cancel</button>
        </form>
    </div>
</div>

<!-- ===================== Departments table ===================== -->
<div class="card">
    <div class="card-head">
        <div>
            <h3>All Departments</h3>
            <p><%= departmentList.size() %> department(s) available</p>
        </div>
    </div>
    <div class="table-wrap">
        <table class="data">
            <thead>
            <tr>
                <th>#</th>
                <th>Department</th>
                <th>Description</th>
                <th>Doctors</th>
                <th>Actions</th>
            </tr>
            </thead>
            <tbody>
            <% if (departmentList.isEmpty()) { %>
                <tr><td colspan="5">
                    <div class="empty-state"><h3>No departments yet</h3>
                        <p>Add the first department using the button above.</p></div>
                </td></tr>
            <% } else {
                   for (Department d : departmentList) { %>
                <tr>
                    <td><%= d.getDeptId() %></td>
                    <td><b><%= d.getDeptName() %></b></td>
                    <td><%= d.getDescription() == null ? "-" : d.getDescription() %></td>
                    <td><%= d.getDoctorCount() %></td>
                    <td>
                        <div class="actions">
                            <button class="btn btn-sm btn-ghost" type="button"
                                    data-id="<%= d.getDeptId() %>"
                                    data-name="<%= d.getDeptName() %>"
                                    data-desc="<%= d.getDescription() == null ? "" : d.getDescription() %>"
                                    onclick="editDepartment(this)">Edit</button>

                            <form action="<%= ctx %>/DepartmentServlet" method="post" style="display:inline;"
                                  data-confirm="Delete department <%= d.getDeptName() %>?">
                                <input type="hidden" name="action" value="delete">
                                <input type="hidden" name="deptId" value="<%= d.getDeptId() %>">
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
