<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- Common footer for all public (guest) pages --%>
<footer class="footer">
    <div class="container">
        <div class="footer-grid">
            <div>
                <h4>&#10010; MediCare Hospital</h4>
                <p>Providing compassionate, advanced and affordable healthcare to the community
                   with experienced doctors and modern medical facilities, 24 hours a day.</p>
            </div>
            <div>
                <h4>Quick Links</h4>
                <ul>
                    <li><a href="<%= ctx %>/index.jsp">Home</a></li>
                    <li><a href="<%= ctx %>/departments.jsp">Departments</a></li>
                    <li><a href="<%= ctx %>/doctors.jsp">Our Doctors</a></li>
                    <li><a href="<%= ctx %>/login.jsp">Patient Login</a></li>
                </ul>
            </div>
            <div>
                <h4>Services</h4>
                <ul>
                    <li>Emergency &amp; Trauma Care</li>
                    <li>Online Appointment</li>
                    <li>Diagnostics &amp; Laboratory</li>
                    <li>In-patient / ICU Facility</li>
                </ul>
            </div>
            <div>
                <h4>Reach Us</h4>
                <ul>
                    <li>Emergency : +91 98765 43210</li>
                    <li>Email : info@medicare.com</li>
                    <li>MG Road, Vijayawada, Andhra Pradesh</li>
                    <li>Mon - Sat : 8:00 AM to 9:00 PM</li>
                </ul>
            </div>
        </div>
        <div class="bottom">
            &copy; 2026 MediCare Hospital Management System &middot; Built with JSP, Servlets, JDBC &amp; MySQL
        </div>
    </div>
</footer>

<script src="<%= ctx %>/js/script.js"></script>
</body>
</html>
