USE hospital_management;

-- 1) Select all departments
SELECT * FROM Departments;

-- 2) Select patient names only
SELECT first_name, last_name FROM Patients;

-- 3) Patients born after 1990
SELECT patient_id, first_name, last_name, date_of_birth
FROM Patients
WHERE date_of_birth > '1990-01-01';

-- 4) Count total patients
SELECT COUNT(*) AS total_patients FROM Patients;

-- 5) List medicines with stock
SELECT m.name, m.strength, p.quantity_in_stock
FROM Medicines m
JOIN Pharmacy p ON p.medicine_id = m.medicine_id
ORDER BY p.quantity_in_stock DESC;

