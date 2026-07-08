USE hospital_management;

-- Monthly appointment volume
SELECT DATE_FORMAT(appointment_datetime, '%Y-%m') AS year_month,
       COUNT(*) AS total_appointments,
       SUM(CASE WHEN status = 'Completed' THEN 1 ELSE 0 END) AS completed_appointments
FROM Appointments
GROUP BY DATE_FORMAT(appointment_datetime, '%Y-%m')
ORDER BY year_month;

