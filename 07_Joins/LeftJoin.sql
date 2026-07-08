USE hospital_management;

-- Left join: all patients, with appointments if any
SELECT p.patient_id,
       CONCAT(p.first_name, ' ', p.last_name) AS patient,
       a.appointment_id,
       a.appointment_datetime,
       a.status
FROM Patients p
LEFT JOIN Appointments a ON a.patient_id = p.patient_id
ORDER BY p.patient_id, a.appointment_datetime;

