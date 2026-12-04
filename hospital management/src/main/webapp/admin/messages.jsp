<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.List" %>
<%@ page import="com.hospital.dao.ContactDAO" %>
<%@ page import="com.hospital.model.ContactMessage" %>
<%
    String pageTitle = "Contact Messages";
    String activePage = "messages";

    List<ContactMessage> messageList = new ContactDAO().getAllMessages();
%>
<%@ include file="/includes/admin-header.jsp" %>

<div class="page-head">
    <div>
        <h1>Contact Messages</h1>
        <p>Messages submitted by visitors through the contact page</p>
    </div>
</div>

<div class="card">
    <div class="card-head">
        <div>
            <h3>Inbox</h3>
            <p><%= messageList.size() %> message(s)</p>
        </div>
    </div>
    <div class="table-wrap">
        <table class="data">
            <thead>
            <tr>
                <th>#</th>
                <th>Name</th>
                <th>Email</th>
                <th>Subject</th>
                <th>Message</th>
                <th>Received On</th>
                <th>Actions</th>
            </tr>
            </thead>
            <tbody>
            <% if (messageList.isEmpty()) { %>
                <tr><td colspan="7">
                    <div class="empty-state"><h3>Inbox is empty</h3>
                        <p>New messages will appear here.</p></div>
                </td></tr>
            <% } else {
                   for (ContactMessage m : messageList) { %>
                <tr>
                    <td><%= m.getMessageId() %></td>
                    <td><b><%= m.getName() %></b></td>
                    <td><%= m.getEmail() %></td>
                    <td><%= m.getSubject() == null ? "-" : m.getSubject() %></td>
                    <td style="max-width:320px;"><%= m.getMessage() %></td>
                    <td><%= m.getCreatedAt() %></td>
                    <td>
                        <div class="actions">
                            <form action="<%= ctx %>/ContactServlet" method="post" style="display:inline;"
                                  data-confirm="Delete this message?">
                                <input type="hidden" name="action" value="delete">
                                <input type="hidden" name="messageId" value="<%= m.getMessageId() %>">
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
