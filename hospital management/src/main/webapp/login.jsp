<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%
    String pageTitle = "Login";
    String errorMessage = (String) request.getAttribute("error");
    String roleValue = (String) request.getAttribute("role");
    String typedUser = (String) request.getAttribute("username");
    if (roleValue == null) { roleValue = "user"; }
    if (typedUser == null) { typedUser = ""; }
%>
<%@ include file="/includes/public-header.jsp" %>

<div class="auth-wrap">
    <div class="auth-card">
        <h2>Welcome Back</h2>
        <p class="sub">Login to manage your hospital appointments</p>

        <% if (errorMessage != null) { %>
            <div class="alert alert-error"><span><%= errorMessage %></span>
                <button class="close" type="button">&times;</button></div>
        <% } %>

        <div class="tabs">
            <button type="button" id="tab-user" onclick="switchRole('user')">Patient Login</button>
            <button type="button" id="tab-admin" onclick="switchRole('admin')">Admin Login</button>
        </div>

        <form action="<%= ctx %>/LoginServlet" method="post" data-validate="true">
            <input type="hidden" name="role" id="role" value="<%= roleValue %>">

            <div class="form-group">
                <label id="userLabel" for="username">Email Address</label>
                <input class="form-control" type="text" id="username" name="username"
                       value="<%= typedUser %>" placeholder="Enter your email address" required>
            </div>

            <div class="form-group">
                <label for="password">Password</label>
                <input class="form-control" type="password" id="password" name="password"
                       placeholder="Enter your password" required>
            </div>

            <button class="btn btn-block" type="submit">Login</button>
        </form>

        <div class="pill-note" id="loginHint" style="margin-top:18px;margin-bottom:0;">
            Demo patient &nbsp;-&gt;&nbsp; email : raj@gmail.com &nbsp;|&nbsp; password : raj123
        </div>

        <div class="auth-foot">
            New patient? <a href="<%= ctx %>/register.jsp">Create an account</a>
        </div>
    </div>
</div>

<script>
    /* reflect the role that was submitted (so the correct tab stays selected) */
    switchRole("<%= roleValue %>");
    var usernameBox = document.getElementById("username");
    if (usernameBox && usernameBox.value) { document.getElementById("password").focus(); }
</script>

<%@ include file="/includes/public-footer.jsp" %>
