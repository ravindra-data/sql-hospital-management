# 🏥 Hospital Management System — SQL Practical Exam

A complete SQL practical exam project that designs and manages a Hospital Management System — featuring 7 interrelated tables with Foreign Keys and ENUM constraints, covering 11 categories of SQL operations from basic CRUD to advanced Window Functions.

---

## 📌 Project Overview

This project builds a fully normalized **Hospital Database** — managing Patients, Doctors, Departments, Appointments, Medical Reports and Billing — and demonstrates 11 real-world SQL concepts used in production-level data systems.

---

## 🗂️ Database Schema

```
Hospital_Management_System
│
├── patients          → patientID, p_name, dob, gender(ENUM), phone, email, address, registration_date
├── doctors           → doctorID, name, specialization, phone, email, available_days, consultation_fees, experience_years
├── department        → departmentID, department_name
├── doctor_department → doctorID*, departmentID*  (Junction Table)
├── appointment       → appointmentID, patientID*, doctorID*, appointment_date, status(ENUM)
├── medical_reports   → recordID, patientID*, doctorID*, diagnosis, prescription, treatment_date
└── billing           → invoiceID, patientID*, appointmentID*, amount, payment_status(ENUM), payment_date

* = Foreign Key
```

---

## 🚀 11 SQL Categories Covered

| # | Category | Operations |
|---|---|---|
| 1 | CRUD | `INSERT`, `UPDATE`, `DELETE` with safe updates |
| 2 | Clauses | `WHERE`, `HAVING`, `LIMIT`, `GROUP BY` |
| 3 | Operators | `AND`, `OR`, `NOT IN` with Subquery |
| 4 | Sorting & Grouping | `ORDER BY`, `GROUP BY`, revenue by department |
| 5 | Aggregate Functions | `SUM()`, `AVG()`, `MIN()`, `MAX()`, `COUNT()` |
| 6 | JOINs | `INNER`, `LEFT`, `RIGHT`, `FULL (UNION)` — 3-table joins |
| 7 | Subqueries | Nested subqueries for top patients, active doctors |
| 8 | Date & Time | `MONTH()`, `DATE_FORMAT()`, `DATE_SUB()`, `INTERVAL` |
| 9 | String Functions | `UPPER()`, `TRIM()`, `IFNULL()` |
| 10 | Window Functions | `RANK()`, `SUM() OVER()` cumulative revenue, running total |
| 11 | CASE Expression | Patient risk level, Doctor seniority category |

---

## 🛠️ Tech Stack

- **Database:** MySQL
- **Concepts:** DDL, DML, ENUM, Foreign Keys, Junction Table, JOINs, Subqueries, Window Functions, CASE
- **Tool:** MySQL Workbench

---

## 📁 Project Structure

```
sql-hospital-management/
│
├── Practical_Exam.sql   # Complete SQL exam script
└── README.md            # Project documentation
```

---

## ▶️ How to Run

1. Clone the repository
```bash
git clone https://github.com/ravindra-data/sql-hospital-management.git
```

2. Open MySQL Workbench

3. Open `Practical_Exam.sql` and run it

4. Database `Hospital_Management_System` will be created with all 7 tables!

---

## 📸 Sample Queries & Output

```sql
-- Doctor Ranking by Patient Count (Window Function)
SELECT doctorID, COUNT(patientID) AS total_patients,
RANK() OVER (ORDER BY COUNT(patientID) DESC) AS ranking
FROM appointment GROUP BY doctorID;

-- Patient Risk Level (CASE)
CASE
    WHEN COUNT(recordID) > 5  THEN 'High'
    WHEN COUNT(recordID) BETWEEN 3 AND 5 THEN 'Medium'
    ELSE 'Low'
END AS patient_risk_level

-- Cumulative Revenue by Month (Window Function)
SUM(SUM(amount)) OVER (ORDER BY MONTH(payment_date))
AS cumulative_revenue

-- Doctor Category by Experience (CASE)
-- > 15 years  → SENIOR
-- 5-15 years  → MID-LEVEL
-- < 5 years   → JUNIOR
```

---

## 💡 What I Learned

- Designing a complex normalized database with 7 tables and Foreign Keys
- Using `ENUM` for constrained column values (gender, status, payment)
- Building a Junction Table (`doctor_department`) for many-to-many relationships
- Writing 3-table JOINs for cross-department revenue analysis
- Using `RANK()` window function to rank doctors by patient count
- Computing cumulative revenue using `SUM() OVER()`
- Categorizing patients and doctors dynamically using `CASE WHEN`

---
