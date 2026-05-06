-- ============================
-- Create Hospital Database
-- ============================
DROP DATABASE IF EXISTS hospital;
CREATE DATABASE hospital;
USE hospital;

-- ============================
-- Table 1: Department
-- ============================
CREATE TABLE department (
    dept_id INT AUTO_INCREMENT PRIMARY KEY,
    dept_name VARCHAR(100) NOT NULL
);

INSERT INTO department (dept_name) VALUES
('Cardiology'),
('Neurology'),
('Dermatology'),
('Pediatrics'),
('Gynecology');

-- ============================
-- Table 2: Doctor
-- ============================
CREATE TABLE doctor (
    doctor_id INT AUTO_INCREMENT PRIMARY KEY,
    doctor_name VARCHAR(100) NOT NULL,
    specialization VARCHAR(100),
    dept_id INT,
    phone VARCHAR(15),
    FOREIGN KEY (dept_id) REFERENCES department(dept_id)
);

INSERT INTO doctor (doctor_name, specialization, dept_id, phone) VALUES
('Dr. BarathRam', 'Cardiologist', 1, '8610438549'),
('Dr. Hrishi Kannan', 'Neurologist', 2, '9876543211'),
('Dr.Divya Dharshini ', 'Dermatologist', 3, '9876543212'),
('Dr. Priya Mohan', 'Pediatrician', 4, '9876543213'),
('Dr. Radha Sharma', 'Gynecologist', 5, '9876543214');

-- ============================
-- Table 3: Patient
-- ============================
CREATE TABLE patient (
    patient_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_name VARCHAR(100) NOT NULL,
    age INT,
    gender ENUM('Male','Female','Other'),
    phone VARCHAR(15)
);

INSERT INTO patient (patient_name, age, gender, phone) VALUES
('Aarav Sharma', 30, 'Male', '9000000001'),
('Ananya Gupta', 25, 'Female', '9000000002'),
('Rohan Das', 45, 'Male', '9000000003'),
('Rahul Verma', 10, 'Male','9000000004'),
('Isha Kapoor', 46, 'Female', '9000000005');

-- ============================
-- Table 4: Appointment
-- ============================
CREATE TABLE appointment (
    appointment_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    appointment_date DATE,
    reason VARCHAR(255),
    FOREIGN KEY (patient_id) REFERENCES patient(patient_id),
    FOREIGN KEY (doctor_id) REFERENCES doctor(doctor_id)
);

INSERT INTO appointment (patient_id, doctor_id, appointment_date, reason) VALUES
(1, 1, '2025-01-10', 'Heart Checkup'),
(2, 2, '2025-01-12', 'Migraine'),
(3, 3, '2025-01-15', 'Hives'),
(4, 4, '2025-01-18', 'Fever & Cold'),
(5, 5, '2025-01-20', 'Ovarian cysts');

-- ============================
-- Table 5: Billing
-- ============================
CREATE TABLE billing (
    bill_id INT AUTO_INCREMENT PRIMARY KEY,
    patient_id INT,
    amount DECIMAL(10,2),
    payment_status ENUM('Paid','Unpaid','Pending'),
    bill_date DATE,
    FOREIGN KEY (patient_id) REFERENCES patient(patient_id)
);

INSERT INTO billing (patient_id, amount, payment_status, bill_date) VALUES
(1, 5000.00, 'Paid', '2025-01-10'),
(2, 2000.00, 'Unpaid', '2025-01-12'),
(3, 3500.00, 'Paid', '2025-01-15'),
(4, 1000.00, 'Pending', '2025-01-18'),
(5, 7000.00, 'Paid', '2025-01-20');

-- ===========================
-- Table 6: Staff
-- ===========================
CREATE TABLE staff (
    staff_id INT AUTO_INCREMENT PRIMARY KEY,
    staff_name VARCHAR(100) NOT NULL,
    dept_id INT,
    role VARCHAR(50),
    salary DECIMAL(10,2) CHECK (salary > 0),
    shift ENUM('Morning','Evening','Night'),
	FOREIGN KEY (dept_id) REFERENCES department(dept_id)
);

INSERT INTO staff (staff_name, role, salary, shift) VALUES
('Ramesh Kumar', 'Nurse', 25000.00, 'Morning'),
('Anita Sharma', 'Receptionist', 18000.00, 'Morning'),
('Suresh Iyer', 'Lab Technician', 22000.00, 'Evening'),
('Meena Gupta', 'Pharmacist', 28000.00, 'Morning'),
('Rajesh Singh', 'Nurse', 26000.00, 'Night'),
('Priya Nair', 'Admin Officer', 35000.00, 'Morning'),
('Karthik Rao', 'Security Guard', 15000.00, 'Night'),
('Lakshmi Devi', 'Housekeeping', 12000.00, 'Evening'),
('Vivek Malhotra', 'Ward Boy', 14000.00, 'Morning'),
('Sunita Reddy', 'Nurse', 27000.00, 'Evening'),
('Deepak Verma', 'IT Support', 30000.00, 'Morning'),
('Harini Subramanian', 'Cashier', 20000.00, 'Morning'),
('Arjun Patel', 'Ambulance Driver', 22000.00, 'Night'),
('Neha Kapoor', 'Dietician', 32000.00, 'Morning'),
('Mohammed Ali', 'Lab Technician', 24000.00, 'Night');

-- ============================
-- Table 7: Medical Record
-- ============================

CREATE TABLE medical_record (
    record_id INT AUTO_INCREMENT PRIMARY KEY,
    appointment_id INT,
    diagnosis VARCHAR(255),
    treatment VARCHAR(255),
    prescription VARCHAR(255),
    record_date DATE,
    FOREIGN KEY (appointment_id) REFERENCES appointment(appointment_id)
);

INSERT INTO medical_record (appointment_id, diagnosis, treatment, prescription, record_date) VALUES
(1, 'High Blood Pressure', 'Lifestyle changes, regular monitoring', 'Amlodipine 5mg daily', '2025-01-10'),
(2, 'Migraine Headache', 'Pain management and rest', 'Sumatriptan 50mg as needed', '2025-01-12'),
(3, 'Skin Allergy (Hives)', 'Topical ointment and antihistamines', 'Cetirizine 10mg daily', '2025-01-15'),
(4, 'Viral Fever & Cold', 'Rest, hydration, paracetamol', 'Paracetamol 500mg thrice daily', '2025-01-18'),
(5, 'Ovarian Cysts', 'Ultrasound monitoring, medication', 'Clomiphene citrate 50mg daily', '2025-01-20'),
(1, 'Follow-up for Heart Checkup', 'Continue previous plan', 'Aspirin 75mg daily', '2025-02-10'),
(2, 'Recurring Migraine', 'Neurological assessment recommended', 'Propranolol 40mg daily', '2025-02-15');

