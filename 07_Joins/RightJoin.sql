USE hospital_management;

-- Right join example (MySQL supports RIGHT JOIN)
-- Show all appointments and the patient (if present)
SELECT a.appointment_id,
       a.appointment_datetime,
       a.status,
       CONCAT(p.first_name, ' ', p.last_name) AS patient
FROM Patients p
RIGHT JOIN Appointments a ON a.patient_id = p.patient_id;

