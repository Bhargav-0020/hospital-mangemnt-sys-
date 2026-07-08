USE hospital_management;

-- Patients age approximation (MySQL)
SELECT patient_id,
       CONCAT(first_name, ' ', last_name) AS patient_name,
       date_of_birth,
       TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE()) AS age_years
FROM Patients;

-- Appointments by day
SELECT DATE(appointment_datetime) AS appt_date, COUNT(*) AS total
FROM Appointments
GROUP BY DATE(appointment_datetime)
ORDER BY appt_date;

