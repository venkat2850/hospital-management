<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.hospital.model.Patient" %>
<%
    String pageTitle = "My Profile";
    String activePage = "profile";
    Patient me = (Patient) session.getAttribute("patient");
%>
<%@ include file="/includes/user-header.jsp" %>

<div class="page-head">
    <div>
        <h1>My Profile</h1>
        <p>Keep your contact information up to date</p>
    </div>
</div>

<div class="grid grid-2">
    <div class="card">
        <div class="card-head"><h3>Edit Details</h3></div>
        <div class="card-body">
            <form action="<%= ctx %>/PatientServlet" method="post" data-validate="true">
                <input type="hidden" name="action" value="updateProfile">

                <div class="form-grid">
                    <div class="form-group full">
                        <label for="fullName">Full Name *</label>
                        <input class="form-control" type="text" id="fullName" name="fullName"
                               value="<%= me.getFullName() %>" required>
                    </div>
                    <div class="form-group full">
                        <label for="email">Email Address (cannot be changed)</label>
                        <input class="form-control" type="email" id="email" name="email"
                               value="<%= me.getEmail() %>" readonly>
                    </div>
                    <div class="form-group">
                        <label for="phone">Mobile Number</label>
                        <input class="form-control" type="text" id="phone" name="phone"
                               value="<%= me.getPhone() == null ? "" : me.getPhone() %>" maxlength="15">
                    </div>
                    <div class="form-group">
                        <label for="gender">Gender</label>
                        <select class="form-control" id="gender" name="gender">
                            <option value="Male"   <%= "Male".equals(me.getGender())   ? "selected" : "" %>>Male</option>
                            <option value="Female" <%= "Female".equals(me.getGender()) ? "selected" : "" %>>Female</option>
                            <option value="Other"  <%= "Other".equals(me.getGender())  ? "selected" : "" %>>Other</option>
                        </select>
                    </div>
                    <div class="form-group">
                        <label for="age">Age</label>
                        <input class="form-control" type="number" id="age" name="age" min="1" max="120"
                               value="<%= me.getAge() %>">
                    </div>
                    <div class="form-group full">
                        <label for="address">Address</label>
                        <input class="form-control" type="text" id="address" name="address"
                               value="<%= me.getAddress() == null ? "" : me.getAddress() %>">
                    </div>
                </div>

                <button class="btn" type="submit">Update Profile</button>
                <a class="btn btn-ghost" href="<%= ctx %>/user/dashboard.jsp">Cancel</a>
            </form>
        </div>
    </div>

    <div>
        <div class="card">
            <div class="card-body" style="text-align:center;">
                <div class="avatar"><%= me.getFullName().substring(0, 1).toUpperCase() %></div>
                <h3><%= me.getFullName() %></h3>
                <p class="text-muted"><%= me.getEmail() %></p>
                <span class="badge badge-approved">Registered Patient</span>
            </div>
        </div>

        <div class="card mt-20">
            <div class="card-head"><h3>Account Information</h3></div>
            <div class="card-body">
                <ul class="meta-list">
                    <li><span>Patient ID</span><span>#<%= me.getPatientId() %></span></li>
                    <li><span>Registered On</span><span><%= me.getCreatedAt() %></span></li>
                    <li><span>Phone</span><span><%= me.getPhone() == null || me.getPhone().isEmpty() ? "-" : me.getPhone() %></span></li>
                    <li><span>Gender</span><span><%= me.getGender() == null ? "-" : me.getGender() %></span></li>
                    <li><span>Age</span><span><%= me.getAge() %></span></li>
                </ul>
                <div class="pill-note mt-20" style="margin-bottom:0;">
                    To change your password or email, please contact the hospital reception.
                </div>
            </div>
        </div>
    </div>
</div>

<%@ include file="/includes/user-footer.jsp" %>
