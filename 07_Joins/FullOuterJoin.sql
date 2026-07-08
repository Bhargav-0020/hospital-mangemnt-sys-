USE hospital_management;

-- MySQL does not support FULL OUTER JOIN directly.
-- This pattern emulates FULL OUTER JOIN using UNION of LEFT and RIGHT joins.

SELECT p.patient_id,
       CONCAT(p.first_name, ' ', p.last_name) AS patient,
       a.appointment_id,
       a.appointment_datetime
FROM Patients p
LEFT JOIN Appointments a ON a.patient_id = p.patient_id

UNION

SELECT p.patient_id,
       CONCAT(p.first_name, ' ', p.last_name) AS patient,
       a.appointment_id,
       a.appointment_datetime
FROM Patients p
RIGHT JOIN Appointments a ON a.patient_id = p.patient_id;

