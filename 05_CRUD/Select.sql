USE hospital_management;

-- List patients
SELECT patient_id, first_name, last_name, date_of_birth, gender, phone
FROM Patients
ORDER BY created_at DESC;

-- Upcoming appointments
SELECT a.appointment_id,
       a.appointment_datetime,
       a.status,
       CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
       CONCAT(s.first_name, ' ', s.last_name) AS doctor_name
FROM Appointments a
JOIN Patients p ON p.patient_id = a.patient_id
JOIN Doctors d ON d.doctor_id = a.doctor_id
JOIN Staff s ON s.staff_id = d.staff_id
WHERE a.appointment_datetime >= CURRENT_TIMESTAMP
ORDER BY a.appointment_datetime;

