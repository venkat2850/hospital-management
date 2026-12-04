<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<% String pageTitle = "About Us"; %>
<%@ include file="/includes/public-header.jsp" %>

<section class="section">
    <div class="container">
        <div class="section-title">
            <h2>About MediCare Hospital</h2>
            <p>Serving the community with trust, technology and compassion</p>
            <div class="bar"></div>
        </div>

        <div class="grid grid-2">
            <div class="card">
                <div class="card-body">
                    <h3>Who We Are</h3>
                    <p class="text-muted mt-10">
                        MediCare is a multi-speciality hospital committed to delivering high quality,
                        patient friendly healthcare. Our team of experienced doctors, skilled nurses and
                        modern diagnostic equipment allow us to treat a wide range of medical conditions
                        under one roof.
                    </p>
                    <p class="text-muted mt-10">
                        From routine health check-ups to complex surgeries and critical care, every patient
                        receives personalised attention and a clear, honest treatment plan.
                    </p>
                </div>
            </div>
            <div class="card">
                <div class="card-body">
                    <h3>Our Mission &amp; Vision</h3>
                    <p class="text-muted mt-10">
                        <b>Mission:</b> To make world class medical care accessible and affordable for every
                        family through ethical practice and continuous innovation.
                    </p>
                    <p class="text-muted mt-10">
                        <b>Vision:</b> To be the most trusted healthcare destination in the region, known for
                        clinical excellence and compassionate service.
                    </p>
                </div>
            </div>
        </div>

        <div class="grid grid-3 mt-20">
            <div class="card"><div class="card-body">
                <div class="dept-icon">24</div>
                <h3>24 x 7 Emergency</h3>
                <p class="text-muted">Emergency and trauma care available round the clock with a dedicated
                   ambulance service.</p>
            </div></div>
            <div class="card"><div class="card-body">
                <div class="dept-icon">ICU</div>
                <h3>Modern ICU</h3>
                <p class="text-muted">Fully equipped intensive care units with ventilator support and
                   continuous monitoring.</p>
            </div></div>
            <div class="card"><div class="card-body">
                <div class="dept-icon">LAB</div>
                <h3>Diagnostics &amp; Lab</h3>
                <p class="text-muted">In-house pathology, radiology and imaging services with quick reports.</p>
            </div></div>
        </div>

        <div class="card mt-20" style="background:linear-gradient(135deg,#101f38,#1f6feb);border:none;">
            <div class="card-body" style="color:#fff;">
                <h2 style="font-size:26px;">Ready to consult a doctor?</h2>
                <p style="color:#d6e4ff;">Create your patient account and book an appointment in a few clicks.</p>
                <div class="flex gap-10 mt-10">
                    <a class="btn btn-light" href="<%= ctx %>/register.jsp">Register Now</a>
                    <a class="btn btn-outline" style="color:#fff;border-color:#fff;" href="<%= ctx %>/doctors.jsp">Browse Doctors</a>
                </div>
            </div>
        </div>
    </div>
</section>

<%@ include file="/includes/public-footer.jsp" %>
