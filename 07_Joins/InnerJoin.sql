USE hospital_management;

-- Inner join: appointments with patient + doctor
SELECT a.appointment_id,
       a.appointment_datetime,
       CONCAT(p.first_name, ' ', p.last_name) AS patient,
       CONCAT(s.first_name, ' ', s.last_name) AS doctor
FROM Appointments a
JOIN Patients p ON p.patient_id = a.patient_id
JOIN Doctors d ON d.doctor_id = a.doctor_id
JOIN Staff s ON s.staff_id = d.staff_id;

