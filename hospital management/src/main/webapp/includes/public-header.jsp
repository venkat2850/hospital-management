<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%--
    Common header for all public (guest) pages.
    The including page must declare :  String pageTitle = "...";
--%>
<%
    String ctx = request.getContextPath();
    Object loggedAdmin = session.getAttribute("admin");
    Object loggedPatient = session.getAttribute("patient");
    String flashSuccess = (String) session.getAttribute("message");
    String flashError = (String) session.getAttribute("error");
    if (flashSuccess != null) { session.removeAttribute("message"); }
    if (flashError != null) { session.removeAttribute("error"); }
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><%= pageTitle %> | MediCare Hospital Management System</title>
    <link rel="stylesheet" href="<%= ctx %>/css/style.css">
</head>
<body>

<header class="navbar">
    <div class="container">
        <a class="brand" href="<%= ctx %>/index.jsp">
            <span class="logo">&#10010;</span>
            Medi<span class="alt">Care</span>
        </a>

        <ul class="nav-links" id="navLinks">
            <li><a href="<%= ctx %>/index.jsp">Home</a></li>
            <li><a href="<%= ctx %>/departments.jsp">Departments</a></li>
            <li><a href="<%= ctx %>/doctors.jsp">Doctors</a></li>
            <li><a href="<%= ctx %>/about.jsp">About Us</a></li>
            <li><a href="<%= ctx %>/contact.jsp">Contact</a></li>
        </ul>

        <div class="nav-actions">
            <% if (loggedAdmin != null) { %>
                <a class="btn btn-sm" href="<%= ctx %>/admin/dashboard.jsp">Admin Dashboard</a>
                <a class="btn btn-sm btn-ghost" href="<%= ctx %>/LogoutServlet">Logout</a>
            <% } else if (loggedPatient != null) { %>
                <a class="btn btn-sm" href="<%= ctx %>/user/dashboard.jsp">My Dashboard</a>
                <a class="btn btn-sm btn-ghost" href="<%= ctx %>/LogoutServlet">Logout</a>
            <% } else { %>
                <a class="btn btn-sm btn-outline" href="<%= ctx %>/login.jsp">Login</a>
                <a class="btn btn-sm" href="<%= ctx %>/register.jsp">Register</a>
            <% } %>
            <button class="menu-toggle" id="menuToggle" type="button">&#9776;</button>
        </div>
    </div>
</header>

<% if (flashSuccess != null || flashError != null) { %>
<div class="container" style="padding-top:18px;">
    <% if (flashSuccess != null) { %>
        <div class="alert alert-success"><span><%= flashSuccess %></span>
            <button class="close" type="button">&times;</button></div>
    <% } %>
    <% if (flashError != null) { %>
        <div class="alert alert-error"><span><%= flashError %></span>
            <button class="close" type="button">&times;</button></div>
    <% } %>
</div>
<% } %>
