package com.hospital.servlet;

import java.io.IOException;

import com.hospital.dao.ContactDAO;
import com.hospital.model.ContactMessage;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

/** Saves the message submitted from the public "Contact Us" page. */
@WebServlet("/ContactServlet")
public class ContactServlet extends HttpServlet {

    private static final long serialVersionUID = 1L;

    private final ContactDAO dao = new ContactDAO();

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        response.sendRedirect(request.getContextPath() + "/contact.jsp");
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.setCharacterEncoding("UTF-8");

        /* admin deletes a message from the inbox */
        if ("delete".equals(LoginServlet.safe(request.getParameter("action")))) {
            int messageId = ServletUtil.parseInt(request.getParameter("messageId"));
            boolean removed = dao.deleteMessage(messageId);
            ServletUtil.flash(request, removed, removed ? "Message deleted successfully."
                                                        : "Unable to delete the message.");
            ServletUtil.redirect(request, response, "/admin/messages.jsp");
            return;
        }

        String name = LoginServlet.safe(request.getParameter("name"));
        String email = LoginServlet.safe(request.getParameter("email"));
        String subject = LoginServlet.safe(request.getParameter("subject"));
        String message = LoginServlet.safe(request.getParameter("message"));

        if (name.isEmpty() || email.isEmpty() || message.isEmpty()) {
            ServletUtil.flash(request, false, "Name, email and message are required.");
            ServletUtil.redirect(request, response, "/contact.jsp");
            return;
        }

        ContactMessage m = new ContactMessage();
        m.setName(name);
        m.setEmail(email);
        m.setSubject(subject);
        m.setMessage(message);

        boolean ok = dao.saveMessage(m) > 0;
        ServletUtil.flash(request, ok, ok ? "Thank you! Your message has been sent to the hospital."
                                          : "Sorry, your message could not be sent.");
        ServletUtil.redirect(request, response, "/contact.jsp");
    }
}
