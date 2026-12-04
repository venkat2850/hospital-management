<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" isErrorPage="true" %>
<%
    String pageTitle = "Something went wrong";
    Object statusCode = request.getAttribute("jakarta.servlet.error.status_code");
    Object errorMessage = request.getAttribute("jakarta.servlet.error.message");
%>
<%@ include file="/includes/public-header.jsp" %>

<section class="section">
    <div class="container">
        <div class="card" style="max-width:720px;margin:0 auto;">
            <div class="card-body text-center">
                <div class="dept-icon" style="margin:0 auto 18px;">!</div>
                <h2 style="color:var(--dark);">
                    <%= statusCode == null ? "Unexpected Error" : "Error " + statusCode %>
                </h2>
                <p class="text-muted mt-10">
                    Sorry, we could not complete your request. Please go back and try again.
                </p>
                <% if (errorMessage != null) { %>
                    <div class="alert alert-error mt-20" style="text-align:left;">
                        <span><%= errorMessage %></span>
                    </div>
                <% } %>
                <div class="flex gap-10 mt-20" style="justify-content:center;">
                    <a class="btn" href="<%= ctx %>/index.jsp">Back to Home</a>
                    <a class="btn btn-ghost" href="javascript:history.back()">Go Back</a>
                </div>
            </div>
        </div>
    </div>
</section>

<%@ include file="/includes/public-footer.jsp" %>
