-- ============================================================
--  MediCare Hospital Management System  -  Database Script
--  Database : MySQL 8.x
--  Run      : mysql -u root -p < hospital_db.sql
-- ============================================================

DROP DATABASE IF EXISTS hospital_db;
CREATE DATABASE hospital_db
    DEFAULT CHARACTER SET utf8mb4
    DEFAULT COLLATE utf8mb4_general_ci;

USE hospital_db;

-- ------------------------------------------------------------
-- 1. Admin table
-- ------------------------------------------------------------
CREATE TABLE admin (
    admin_id   INT AUTO_INCREMENT PRIMARY KEY,
    username   VARCHAR(50)  NOT NULL UNIQUE,
    password   VARCHAR(100) NOT NULL,
    full_name  VARCHAR(100) NOT NULL,
    email      VARCHAR(100)
) ENGINE = InnoDB;

-- ------------------------------------------------------------
-- 2. Patient (registered user) table
-- ------------------------------------------------------------
CREATE TABLE patient (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name  VARCHAR(100) NOT NULL,
    email      VARCHAR(100) NOT NULL UNIQUE,
    password   VARCHAR(100) NOT NULL,
    phone      VARCHAR(15),
    gender     VARCHAR(10),
    age        INT,
    address    VARCHAR(255),
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE = InnoDB;

-- ------------------------------------------------------------
-- 3. Department table
-- ------------------------------------------------------------
CREATE TABLE department (
    dept_id     INT AUTO_INCREMENT PRIMARY KEY,
    dept_name   VARCHAR(100) NOT NULL UNIQUE,
    description VARCHAR(255)
) ENGINE = InnoDB;

-- ------------------------------------------------------------
-- 4. Doctor table
-- ------------------------------------------------------------
CREATE TABLE doctor (
    doctor_id      INT AUTO_INCREMENT PRIMARY KEY,
    doctor_name    VARCHAR(100) NOT NULL,
    dept_id        INT,
    specialization VARCHAR(100),
    email          VARCHAR(100),
    phone          VARCHAR(15),
    experience     INT,
    consultation_fee DECIMAL(10,2),
    available_days VARCHAR(100),
    CONSTRAINT fk_doctor_dept FOREIGN KEY (dept_id)
        REFERENCES department (dept_id) ON DELETE SET NULL
) ENGINE = InnoDB;

-- ------------------------------------------------------------
-- 5. Appointment table
-- ------------------------------------------------------------
CREATE TABLE appointment (
    appointment_id   INT AUTO_INCREMENT PRIMARY KEY,
    patient_id       INT NOT NULL,
    doctor_id        INT NOT NULL,
    appointment_date DATE NOT NULL,
    appointment_time VARCHAR(20),
    reason           VARCHAR(255),
    status           VARCHAR(20) DEFAULT 'Pending',
    created_at       TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_appt_patient FOREIGN KEY (patient_id)
        REFERENCES patient (patient_id) ON DELETE CASCADE,
    CONSTRAINT fk_appt_doctor FOREIGN KEY (doctor_id)
        REFERENCES doctor (doctor_id) ON DELETE CASCADE
) ENGINE = InnoDB;

-- ------------------------------------------------------------
-- 6. Contact / Feedback table
-- ------------------------------------------------------------
CREATE TABLE contact_message (
    message_id INT AUTO_INCREMENT PRIMARY KEY,
    name       VARCHAR(100) NOT NULL,
    email      VARCHAR(100) NOT NULL,
    subject    VARCHAR(150),
    message    TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE = InnoDB;

-- ============================================================
--  Sample Data
-- ============================================================

-- Login for admin  ->  username : admin        password : admin123
INSERT INTO admin (username, password, full_name, email) VALUES
('admin', 'admin123', 'Hospital Administrator', 'admin@medicare.com');

-- Login for patient ->  email : raj@gmail.com   password : raj123
INSERT INTO patient (full_name, email, password, phone, gender, age, address) VALUES
('Raj Kumar',   'raj@gmail.com',   'raj123',   '9876543210', 'Male',   28, 'Vijayawada, Andhra Pradesh'),
('Priya Sharma','priya@gmail.com', 'priya123', '9876543211', 'Female', 32, 'Hyderabad, Telangana'),
('Arjun Reddy', 'arjun@gmail.com', 'arjun123', '9876543212', 'Male',   45, 'Bengaluru, Karnataka');

INSERT INTO department (dept_name, description) VALUES
('Cardiology',      'Heart and blood vessel related treatments'),
('Neurology',       'Brain, spine and nervous system care'),
('Orthopaedics',    'Bones, joints and muscle treatment'),
('Pediatrics',      'Medical care for infants, children and teenagers'),
('Dermatology',     'Skin, hair and nail related problems'),
('General Medicine','General health checks and common illness treatment');

INSERT INTO doctor (doctor_name, dept_id, specialization, email, phone, experience, consultation_fee, available_days) VALUES
('Dr. Ramesh Babu',   1, 'Interventional Cardiologist', 'ramesh@medicare.com',  '9000011111', 15, 800.00, 'Mon, Wed, Fri'),
('Dr. Sunitha Rao',   1, 'Cardiac Surgeon',             'sunitha@medicare.com', '9000011112', 12, 900.00, 'Tue, Thu, Sat'),
('Dr. Anil Kumar',    2, 'Neurologist',                 'anil@medicare.com',    '9000011113', 10, 700.00, 'Mon, Tue, Thu'),
('Dr. Kavitha Nair',  3, 'Orthopaedic Surgeon',         'kavitha@medicare.com', '9000011114', 9,  650.00, 'Wed, Fri, Sat'),
('Dr. Vivek Sharma',  4, 'Pediatrician',                'vivek@medicare.com',   '9000011115', 8,  500.00, 'Mon, Tue, Wed, Thu, Fri'),
('Dr. Meena Joshi',   5, 'Dermatologist',               'meena@medicare.com',   '9000011116', 7,  550.00, 'Tue, Thu, Sat'),
('Dr. Farhan Ali',    6, 'General Physician',           'farhan@medicare.com',  '9000011117', 14, 400.00, 'Mon to Sat'),
('Dr. Lakshmi Devi',  2, 'Neuro Physician',             'lakshmi@medicare.com', '9000011118', 11, 750.00, 'Wed, Fri');

INSERT INTO appointment (patient_id, doctor_id, appointment_date, appointment_time, reason, status) VALUES
(1, 1, CURDATE(),                      '10:00 AM', 'Regular heart check-up',      'Approved'),
(2, 5, DATE_ADD(CURDATE(), INTERVAL 1 DAY), '11:30 AM', 'Child fever and cold',         'Pending'),
(3, 3, DATE_ADD(CURDATE(), INTERVAL 2 DAY), '04:00 PM', 'Frequent headache',            'Pending');

INSERT INTO contact_message (name, email, subject, message) VALUES
('Suresh', 'suresh@gmail.com', 'Emergency contact', 'Please share ambulance contact details.');
