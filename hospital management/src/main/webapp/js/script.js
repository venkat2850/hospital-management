/* =====================================================================
   MediCare Hospital Management System - Client side scripts
   ===================================================================== */

document.addEventListener("DOMContentLoaded", function () {

    /* ---------- Mobile navigation ---------- */
    var menuToggle = document.getElementById("menuToggle");
    if (menuToggle) {
        menuToggle.addEventListener("click", function () {
            var links = document.getElementById("navLinks");
            if (links) { links.classList.toggle("open"); }
        });
    }
    var sideToggle = document.getElementById("sideToggle");
    if (sideToggle) {
        sideToggle.addEventListener("click", function () {
            var sidebar = document.querySelector(".sidebar");
            if (sidebar) { sidebar.classList.toggle("open"); }
        });
    }

    /* ---------- Auto hide flash messages ---------- */
    document.querySelectorAll(".alert").forEach(function (box) {
        var close = box.querySelector(".close");
        if (close) {
            close.addEventListener("click", function () { box.style.display = "none"; });
        }
        setTimeout(function () { box.style.display = "none"; }, 6000);
    });

    /* ---------- Delete confirmation ---------- */
    document.querySelectorAll("form[data-confirm]").forEach(function (form) {
        form.addEventListener("submit", function (e) {
            if (!window.confirm(form.getAttribute("data-confirm"))) {
                e.preventDefault();
            }
        });
    });

    /* ---------- Appointment date: not before today ---------- */
    var dateInput = document.getElementById("appointmentDate");
    if (dateInput) {
        var today = new Date().toISOString().split("T")[0];
        dateInput.min = today;
    }

    /* ---------- Filter doctors by selected department ---------- */
    var deptSelect = document.getElementById("deptFilter");
    if (deptSelect) {
        var doctorSelect = document.getElementById("doctorSelect");
        deptSelect.addEventListener("change", function () {
            var dept = deptSelect.value;
            var first = true;
            Array.prototype.forEach.call(doctorSelect.options, function (opt) {
                if (opt.value === "") { return; }
                var show = (dept === "" || opt.getAttribute("data-dept") === dept);
                opt.hidden = !show;
                opt.disabled = !show;
                if (show && first) { doctorSelect.value = opt.value; first = false; }
            });
        });
        deptSelect.dispatchEvent(new Event("change"));
    }

    /* ---------- Client side validation ---------- */
    document.querySelectorAll("form[data-validate]").forEach(function (form) {
        form.addEventListener("submit", function (e) {
            var invalid = null;
            form.querySelectorAll("[required]").forEach(function (field) {
                if (!field.value.trim()) { invalid = invalid || field; }
            });
            if (invalid) {
                e.preventDefault();
                alert("Please fill the required field: " + (invalid.previousElementSibling
                        ? invalid.previousElementSibling.textContent.replace("*", "").trim()
                        : invalid.name));
                invalid.focus();
                return;
            }
            var pass = form.querySelector("input[name='password']");
            var confirm = form.querySelector("input[name='confirmPassword']");
            if (pass && confirm && pass.value !== confirm.value) {
                e.preventDefault();
                alert("Password and confirm password do not match.");
                confirm.focus();
            }
        });
    });
});

/* ---------- Login page: switch between Admin / Patient ---------- */
function switchRole(role) {
    var tabs = document.querySelectorAll(".tabs button");
    tabs.forEach(function (t) { t.classList.remove("active"); });
    var active = document.getElementById("tab-" + role);
    if (active) { active.classList.add("active"); }

    document.getElementById("role").value = role;
    var label = document.getElementById("userLabel");
    var input = document.getElementById("username");
    var hint = document.getElementById("loginHint");

    if (role === "admin") {
        label.textContent = "Admin User Name";
        input.placeholder = "Enter admin user name";
        if (hint) { hint.textContent = "Demo admin  ->  user name : admin   |   password : admin123"; }
    } else {
        label.textContent = "Email Address";
        input.placeholder = "Enter your email address";
        if (hint) { hint.textContent = "Demo patient  ->  email : raj@gmail.com   |   password : raj123"; }
    }
    input.focus();
}

/* ---------- Doctor form: fill the form for editing ---------- */
function editDoctor(button) {
    var d = button.dataset;
    document.getElementById("doctorFormTitle").textContent = "Edit Doctor Details";
    document.getElementById("doctorAction").value = "update";
    document.getElementById("doctorId").value = d.id;
    document.getElementById("doctorName").value = d.name;
    document.getElementById("deptId").value = d.dept;
    document.getElementById("specialization").value = d.spec;
    document.getElementById("doctorEmail").value = d.email;
    document.getElementById("doctorPhone").value = d.phone;
    document.getElementById("experience").value = d.exp;
    document.getElementById("consultationFee").value = d.fee;
    document.getElementById("availableDays").value = d.days;
    openFormPanel("doctorFormPanel", "doctorFormTitle");
}

/* ---------- Department form: fill the form for editing ---------- */
function editDepartment(button) {
    var d = button.dataset;
    document.getElementById("deptFormTitle").textContent = "Edit Department";
    document.getElementById("deptAction").value = "update";
    document.getElementById("deptId").value = d.id;
    document.getElementById("deptName").value = d.name;
    document.getElementById("deptDescription").value = d.desc;
    openFormPanel("deptFormPanel", "deptFormTitle");
}

function openFormPanel(panelId, titleId) {
    var panel = document.getElementById(panelId);
    if (panel) {
        panel.style.display = "block";
        panel.scrollIntoView({ behavior: "smooth", block: "center" });
    }
}

function resetDoctorForm() {
    document.getElementById("doctorForm").reset();
    document.getElementById("doctorAction").value = "add";
    document.getElementById("doctorId").value = "0";
    document.getElementById("doctorFormTitle").textContent = "Add New Doctor";
    document.getElementById("doctorFormPanel").style.display = "none";
}

function resetDepartmentForm() {
    document.getElementById("deptForm").reset();
    document.getElementById("deptAction").value = "add";
    document.getElementById("deptId").value = "0";
    document.getElementById("deptFormTitle").textContent = "Add New Department";
    document.getElementById("deptFormPanel").style.display = "none";
}

function showDoctorForm() {
    document.getElementById("doctorForm").reset();
    document.getElementById("doctorAction").value = "add";
    document.getElementById("doctorId").value = "0";
    document.getElementById("doctorFormTitle").textContent = "Add New Doctor";
    openFormPanel("doctorFormPanel", "doctorFormTitle");
}

function showDepartmentForm() {
    document.getElementById("deptForm").reset();
    document.getElementById("deptAction").value = "add";
    document.getElementById("deptId").value = "0";
    document.getElementById("deptFormTitle").textContent = "Add New Department";
    openFormPanel("deptFormPanel", "deptFormTitle");
}
