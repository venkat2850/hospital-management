<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<% String pageTitle = "Contact Us"; %>
<%@ include file="/includes/public-header.jsp" %>

<section class="section">
    <div class="container">
        <div class="section-title">
            <h2>Contact MediCare Hospital</h2>
            <p>We are here to help you - reach us any time</p>
            <div class="bar"></div>
        </div>

        <div class="grid grid-2">
            <div class="card">
                <div class="card-head"><h3>Send us a message</h3></div>
                <div class="card-body">
                    <form action="<%= ctx %>/ContactServlet" method="post" data-validate="true">
                        <div class="form-grid">
                            <div class="form-group">
                                <label for="name">Your Name *</label>
                                <input class="form-control" type="text" id="name" name="name"
                                       placeholder="Enter your name" required>
                            </div>
                            <div class="form-group">
                                <label for="email">Email Address *</label>
                                <input class="form-control" type="email" id="email" name="email"
                                       placeholder="you@example.com" required>
                            </div>
                            <div class="form-group full">
                                <label for="subject">Subject</label>
                                <input class="form-control" type="text" id="subject" name="subject"
                                       placeholder="e.g. Appointment enquiry">
                            </div>
                            <div class="form-group full">
                                <label for="message">Message *</label>
                                <textarea class="form-control" id="message" name="message"
                                          placeholder="Type your message here..." required></textarea>
                            </div>
                        </div>
                        <button class="btn" type="submit">Send Message</button>
                    </form>
                </div>
            </div>

            <div class="card">
                <div class="card-head"><h3>Hospital Information</h3></div>
                <div class="card-body">
                    <ul class="meta-list">
                        <li><span>Emergency</span><span>+91 98765 43210</span></li>
                        <li><span>Reception</span><span>+91 98765 43211</span></li>
                        <li><span>Email</span><span>info@medicare.com</span></li>
                        <li><span>Address</span><span>MG Road, Vijayawada, AP</span></li>
                        <li><span>OPD Timings</span><span>8:00 AM - 9:00 PM</span></li>
                        <li><span>Emergency Care</span><span>24 Hours</span></li>
                    </ul>

                    <div class="pill-note mt-20" style="margin-bottom:0;">
                        For an appointment, please <a href="<%= ctx %>/login.jsp">login</a> to your patient
                        account or <a href="<%= ctx %>/register.jsp">register</a> first.
                    </div>
                </div>
            </div>
        </div>
    </div>
</section>

<%@ include file="/includes/public-footer.jsp" %>
