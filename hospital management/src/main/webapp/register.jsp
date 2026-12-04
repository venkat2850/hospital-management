<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    String pageTitle = "Patient Registration";
    String errorMessage = (String) request.getAttribute("error");

    String vFullName = (String) request.getAttribute("fullName");
    String vEmail    = (String) request.getAttribute("email");
    String vPhone    = (String) request.getAttribute("phone");
    String vGender   = (String) request.getAttribute("gender");
    String vAge      = (String) request.getAttribute("age");
    String vAddress  = (String) request.getAttribute("address");
    if (vFullName == null) { vFullName = ""; }
    if (vEmail == null)    { vEmail = ""; }
    if (vPhone == null)    { vPhone = ""; }
    if (vGender == null)   { vGender = "Male"; }
    if (vAge == null)      { vAge = ""; }
    if (vAddress == null)  { vAddress = ""; }
%>
<%@ include file="/includes/public-header.jsp" %>

<div class="auth-wrap">
    <div class="auth-card auth-wide">
        <h2>Create Your Patient Account</h2>
        <p class="sub">Register once and book appointments anytime</p>

        <% if (errorMessage != null) { %>
            <div class="alert alert-error"><span><%= errorMessage %></span>
                <button class="close" type="button">&times;</button></div>
        <% } %>

        <form action="<%= ctx %>/RegisterServlet" method="post" data-validate="true">
            <div class="form-grid">
                <div class="form-group">
                    <label for="fullName">Full Name *</label>
                    <input class="form-control" type="text" id="fullName" name="fullName"
                           value="<%= vFullName %>" placeholder="e.g. Raj Kumar" required>
                </div>
                <div class="form-group">
                    <label for="email">Email Address *</label>
                    <input class="form-control" type="email" id="email" name="email"
                           value="<%= vEmail %>" placeholder="you@example.com" required>
                </div>
                <div class="form-group">
                    <label for="password">Password *</label>
                    <input class="form-control" type="password" id="password" name="password"
                           placeholder="Minimum 4 characters" required>
                </div>
                <div class="form-group">
                    <label for="confirmPassword">Confirm Password *</label>
                    <input class="form-control" type="password" id="confirmPassword" name="confirmPassword"
                           placeholder="Re-enter the password" required>
                </div>
                <div class="form-group">
                    <label for="phone">Mobile Number</label>
                    <input class="form-control" type="text" id="phone" name="phone"
                           value="<%= vPhone %>" placeholder="10 digit mobile number" maxlength="15">
                </div>
                <div class="form-group">
                    <label for="gender">Gender</label>
                    <select class="form-control" id="gender" name="gender">
                        <option value="Male"   <%= "Male".equals(vGender)   ? "selected" : "" %>>Male</option>
                        <option value="Female" <%= "Female".equals(vGender) ? "selected" : "" %>>Female</option>
                        <option value="Other"  <%= "Other".equals(vGender)  ? "selected" : "" %>>Other</option>
                    </select>
                </div>
                <div class="form-group">
                    <label for="age">Age *</label>
                    <input class="form-control" type="number" id="age" name="age" min="1" max="120"
                           value="<%= vAge %>" placeholder="e.g. 28" required>
                </div>
                <div class="form-group full">
                    <label for="address">Address</label>
                    <input class="form-control" type="text" id="address" name="address"
                           value="<%= vAddress %>" placeholder="House no, street, city">
                </div>
            </div>

            <button class="btn btn-block" type="submit">Register Me</button>
        </form>

        <div class="auth-foot">
            Already registered? <a href="<%= ctx %>/login.jsp">Login here</a>
        </div>
    </div>
</div>

<%@ include file="/includes/public-footer.jsp" %>
