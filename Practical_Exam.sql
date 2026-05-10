-- PRACTICAL EXAM :- HOSPITAL MANAGMENT SYSTEM

-- STUDENT NAME :- RAVINDRA KUMAR VADHER
-- ID :- 11638 

-- ===========================================================================================================
-- 1. CREATE DATABASE 

CREATE DATABASE Hospital_Managmnet_System;
USE Hospital_Managmnet_System;

-- ===========================================================================================================
-- 2. CREATE TABLE PATIENTS

CREATE TABLE patients(
	patientID INT PRIMARY KEY AUTO_INCREMENT,
    p_name VARCHAR(30),
    dob DATE,
    gender ENUM('M','F'),
    phone_number INT NOT NULL,
    email VARCHAR(60),
    address VARCHAR(80),
    registration_date DATE
);

-- =========================================================================================================
-- 3. CREATE TABLE DOCTORS

CREATE TABLE doctors(
	doctorID INT PRIMARY KEY ,
    name VARCHAR(20),
    specialization VARCHAR(30),
    phone_no VARCHAR(15),
    email VARCHAR(60),
    available_days VARCHAR(30),
    consultation_fees INT,
    experience_years INT
);

-- ===========================================================================================================
-- 4. CREATE TABLE DEPARTMENT

CREATE TABLE department(
	departmentID INT PRIMARY KEY AUTO_INCREMENT,
    department_name VARCHAR(40)
);

-- ===========================================================================================================
-- 5. CREATE TABLE DOCTORS DEPARTMENT

CREATE TABLE doctor_department(
	doctorID INT,
    departmentID INT,
    
    FOREIGN KEY (doctorID)
    REFERENCES doctors (doctorID),
    
    FOREIGN KEY (departmentID)
    REFERENCES department (departmentID)
);

-- ==========================================================================================================
-- 6. CREATE TABLE APPOINTMENTS

CREATE TABLE appointment(
	appointmentID INT PRIMARY KEY AUTO_INCREMENT,
    patientID INT,
    doctorID INT,
    appointment_date DATE,
    status ENUM('Scheduled','Completed','Cancelled'),
    
    FOREIGN KEY (patientID)
    REFERENCES patients (patientID),
    
    FOREIGN KEY (doctorID)
    REFERENCES doctors (doctorID)
);

-- ===========================================================================================================
-- 7. CREATE TABLE MEDICAL REPORTS

CREATE TABLE medical_reports(
	recordID INT PRIMARY KEY AUTO_INCREMENT,
    patientID INT,
    doctorID INT,
    diagnosis TEXT,
    prescription TEXT, 
    treatment_date DATE,
    
    FOREIGN KEY (patientID)
    REFERENCES patients (patientID),
    
    FOREIGN KEY (doctorID)
    REFERENCES doctors (doctorID)
);

-- ==========================================================================================================
-- 8. CREATE TABLE BILLING

CREATE TABLE billing(
	invoiceID INT PRIMARY KEY AUTO_INCREMENT,
    patientID INT,
    appointmentID INT,
    amount INT,
    payment_status ENUM('Paid','Pending','Cancelled'),
    payment_date DATE,
    
    FOREIGN KEY (patientID)
    REFERENCES patients (patientID),
    
    FOREIGN KEY (appointmentID)
    REFERENCES appointment (appointmentID)
);

-- ===========================================================================================================
-- ADD DATA INTO TABLES 

-- 1. PATIENTS

INSERT INTO patients
(p_name, dob, gender, phone_number, email, address, registration_date)
VALUES 
('Ravindra', '2003-10-25', 'M', 909090, 'ravindra@gmail.com', '12 air force jamnagar', '2023-08-08'),
('Jyotika', '2006-06-02', 'F', 808080, 'jyotika@gmail.com', '10 krishna mandir arrah', '2023-10-10'),
('Vishal', '2002-02-10', 'M', 101010, 'vishal@gmail.com', '123 township surendra nagar', '2024-09-09');

-- 2. DOCTORS

INSERT INTO doctors
(doctorID, name, specialization, phone_no, email, available_days, consultation_fees)
VALUES
(101, 'Dr.RK', 'neurology', 12345, 'rk@doc.com', 'Mon Tue', 1500),
(102, 'Dr. Jyotika', 'cardiology', 45678, 'jyotika@doc.com', 'Wed Thu', 1000);

-- 3. DEPARTMENTS

INSERT INTO department (department_name)
VALUES 
('Cardiology'),
('Neurology');

-- 4. DOCTORS DEPARTMENTS

INSERT INTO doctor_department
(doctorID, departmentID)
VALUES
(101,2),
(102,1);

-- 5. APPOINTMENTS

INSERT INTO appointment
(patientID, doctorID, appointment_date, status)
VALUES
(1,102, '2024-12-12', 'Scheduled'),
(3,102, '2024-12-13', 'Cancelled'),
(2,101, '2024-12-14', 'Completed');

-- 6. MEDICAL REPORTS 

INSERT INTO medical_reports
(patientID, doctorID, diagnosis, prescription, treatment_date)
VALUES
(2,101, 'Fever', 'antibiotic', '2024-12-14');

-- 7. BILLING

INSERT INTO billing
(patientID, appointmentID, amount, payment_status, payment_date)
VALUES
(1,1, 1500, 'Paid', '2024-12-14');

-- ==========================================================================================================
-- FETCHING ALL TABLES RECORDS

SELECT * FROM patients;
SELECT * FROM doctors;
SELECT * FROM department;
SELECT * FROM doctor_department;
SELECT * FROM appointment;
SELECT * FROM medical_reports;
SELECT * FROM billing;

-- ===========================================================================================================
-- 1. CRUD 

SET SQL_SAFE_UPDATES = 0;

UPDATE patients
SET address = '94 tirupati jamnagar'
WHERE patientID = 1;

SELECT * FROM patients;

DELETE FROM appointment
WHERE status='Cancelled'
AND appointment_date < DATE_SUB(CURDATE(),INTERVAL 6 MONTH);

SELECT * FROM appointment;

-- ===========================================================================================================
-- 2. CLASUE (WHERE , HAVING , LIMIT)

SELECT * 
FROM patients
WHERE registration_date >= DATE_SUB(CURDATE(), INTERVAL 2 YEAR);

SELECT 
	patientID,
    SUM(amount) AS highest_paid
FROM billing
GROUP BY patientID
HAVING SUM(amount) > 0;

SELECT * FROM doctors
WHERE consultation_fees > 1000;

-- ==========================================================================================================
-- 3. OPEARTORS (AND, OR , NOT)

SELECT *
FROM appointment
WHERE status = 'Scheduled'
AND doctorID = 102;

SELECT *
FROM doctors
WHERE specialization = 'neurology'
OR specialization = 'cardiology';

SELECT *
FROM patients
WHERE patientID NOT IN
(
    SELECT patientID
    FROM appointment
    WHERE appointment_date >= DATE_SUB(CURDATE(), INTERVAL 1 YEAR)
);

-- ==========================================================================================================
-- 4. SORTING & GROUPING DATA (ORDER BY , GROUP BY )

SELECT * 
FROM doctors
ORDER BY specialization;

SELECT 
	doctorID,
    COUNT(patientID) AS total_patient
FROM appointment
GROUP BY doctorID;

SELECT 
	d.department_name, 
    SUM(b.amount) as total_revenue
FROM Billing b
JOIN appointment a 
	ON b.appointmentID = a.appointmentID
JOIN doctor_department dd 
	ON a.doctorID = dd.doctorID
JOIN department d 
	ON dd.departmentID = d.departmentID
GROUP BY d.department_name;

-- ==========================================================================================================
-- 5. AGGREGATE FUNCTION (SUM,AVG,MIN,MAX,COUNT)

SELECT 
	SUM(amount) AS total_revenue 
FROM billing
WHERE payment_status = 'Paid';

SELECT 
	doctorID,
    COUNT(*) AS visited
FROM appointment 
GROUP BY doctorID;

SELECT
	AVG(consultation_fees)
    AS avg_fee
FROM doctors;

-- ==========================================================================================================
-- 6. JOINS

SELECT 
	dc.name,
    d.department_name
FROM doctors dc
INNER JOIN doctor_department dd 
	ON dc.doctorID = dd.doctorID
INNER JOIN department d
	ON dd.departmentID = d.departmentID;
    
SELECT 
	p.p_name,
    a.appointment_date
FROM patients p
LEFT JOIN appointment a 
	ON p.patientID = a.patientID 
WHERE a.status = 'Completed';

SELECT
	a.appointmentID,
    b.payment_status
FROM billing b
RIGHT JOIN appointment a
	ON a.appointmentID = b.appointmentID
WHERE b.invoiceID IS NULL;

SELECT
	p.p_name,
    a.appointmentID
FROM patients p
LEFT JOIN appointment a 
	ON p.patientID = a.patientID
UNION
SELECT 
	p.p_name,
    a.appointmentID
FROM patients p
RIGHT JOIN appointment a
	ON p.patientID = a.patientID;
    
-- ==========================================================================================================
-- 7. SUBQUERIES

SELECT name
FROM doctors 
WHERE doctorID IN(
	SELECT doctorID
    FROM appointment 
    GROUP BY doctorID
    HAVING COUNT(DISTINCT patientID) > 50
);

SELECT p_name
FROM patients
WHERE patientID = (
	SELECT patientID 
    FROM billing
    GROUP BY patientID
	ORDER BY SUM(amount)
    LIMIT 1
);

SELECT *
FROM appointment 
WHERE doctorID IN(
	SELECT doctorID
    FROM doctors
    WHERE specialization = 'Dermatology'
);

-- =========================================================================================================
-- 8. DATE AND TIME

SELECT 
	appointmentID,
    MONTH(appointment_date) AS appoint_month
FROM appointment;

SELECT 
	DATE_FORMAT(treatment_date, '%d-%m-%y')
    AS formatted_date
FROM medical_reports;

-- ===========================================================================================================
-- 9. STRING MANIPULATION

SELECT UPPER(p_name) FROM patients;
SELECT TRIM(name) FROM doctors;
SELECT 
	p_name,
    IFNULL(phone_number, 'Not Available')
    AS phone_contact
FROM patients;

-- ==========================================================================================================
-- 10. WINDOW FUNCTION

SELECT
	doctorID,
    COUNT(patientID) AS total_patients,
    RANK() OVER (ORDER BY COUNT(patientID) DESC) AS ranking
FROM appointment
GROUP BY doctorID;

SELECT 
	MONTH(payment_date) AS month,
    SUM(amount),
    SUM(SUM(amount)) OVER (ORDER BY MONTH(payment_date)) AS culumative_revenue
FROM billing
GROUP BY MONTH(payment_date);

SELECT 
	appointment_date,
    COUNT(*)
    OVER (ORDER BY appointment_date) AS running_total
FROM appointment;

-- ===========================================================================================================
-- 11. CASE EXPRESSION

SELECT
	patientID,
    COUNT(recordID) AS record_count,
	CASE
		WHEN COUNT(recordID) > 5 THEN 'High'
		WHEN COUNT(recordID) BETWEEN 3 AND 5 THEN 'Medium'
		ELSE 'Low'
	END AS patient_risk_level
FROM medical_reports
GROUP BY patientID;

SELECT 
	name,
    experience_years,
    CASE
		WHEN experience_years > 15 THEN 'SENIOR'
        WHEN experience_years BETWEEN 5 AND 15 THEN 'MID-LEVEL'
        ELSE 'JUNIOR'
	END AS doctor_category
FROM doctors;

-- ==========================================================================================================