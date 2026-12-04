<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="com.hospital.model.Admin" %>
<%--
    Sidebar + topbar layout for all admin pages.
    The including page must declare :
        String pageTitle  = "...";
        String activePage = "dashboard";
--%>
<%
    String ctx = request.getContextPath();
    Admin sessionAdmin = (Admin) session.getAttribute("admin");
    if (sessionAdmin == null) {
        response.sendRedirect(ctx + "/login.jsp");
        return;
    }
    String dashSuccess = (String) session.getAttribute("message");
    String dashError   = (String) session.getAttribute("error");
    if (dashSuccess != null) { session.removeAttribute("message"); }
    if (dashError != null)   { session.removeAttribute("error"); }

    String adminInitial = sessionAdmin.getFullName() == null || sessionAdmin.getFullName().isEmpty()
            ? "A" : sessionAdmin.getFullName().substring(0, 1).toUpperCase();

    String[][] adminMenu = {
        { "dashboard",    "&#9632;", "Dashboard",        "/admin/dashboard.jsp" },
        { "doctors",      "&#10010;", "Doctors",         "/admin/doctors.jsp" },
        { "departments",  "&#9670;", "Departments",     "/admin/departments.jsp" },
        { "appointments", "&#9679;", "Appointments",    "/admin/appointments.jsp" },
        { "patients",     "&#9635;", "Patients",        "/admin/patients.jsp" },
        { "messages",     "&#9993;", "Contact Messages", "/admin/messages.jsp" }
    };
%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title><%= pageTitle %> | Admin Panel - MediCare</title>
    <link rel="stylesheet" href="<%= ctx %>/css/style.css">
</head>
<body>
<div class="dash">

    <aside class="sidebar" id="sidebar">
        <a class="brand" href="<%= ctx %>/admin/dashboard.jsp">
            <span class="logo">&#10010;</span> MediCare
        </a>

        <div class="side-label">Administration</div>
        <nav>
            <% for (String[] item : adminMenu) { %>
                <a class="<%= item[0].equals(activePage) ? "active" : "" %>" href="<%= ctx + item[3] %>">
                    <span class="ic"><%= item[1] %></span> <%= item[2] %>
                </a>
            <% } %>
        </nav>

        <div class="side-label">Shortcuts</div>
        <nav>
            <a href="<%= ctx %>/index.jsp"><span class="ic">&#9751;</span> Visit Website</a>
            <a href="<%= ctx %>/LogoutServlet"><span class="ic">&#9749;</span> Logout</a>
        </nav>
    </aside>

    <div class="main">
        <div class="topbar">
            <div class="flex center gap-10">
                <button class="menu-toggle" id="sideToggle" type="button">&#9776;</button>
                <h2><%= pageTitle %></h2>
            </div>
            <div class="who">
                <span>Welcome, <b><%= sessionAdmin.getFullName() %></b></span>
                <div class="avatar-sm"><%= adminInitial %></div>
                <a class="btn btn-sm btn-ghost" href="<%= ctx %>/LogoutServlet">Logout</a>
            </div>
        </div>

        <div class="content">
            <% if (dashSuccess != null) { %>
                <div class="alert alert-success"><span><%= dashSuccess %></span>
                    <button class="close" type="button">&times;</button></div>
            <% } %>
            <% if (dashError != null) { %>
                <div class="alert alert-error"><span><%= dashError %></span>
                    <button class="close" type="button">&times;</button></div>
            <% } %>
