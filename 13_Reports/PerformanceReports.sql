USE hospital_management;

-- Doctor workload (appointments count)
SELECT CONCAT(s.first_name, ' ', s.last_name) AS doctor_name,
       d.specialization,
       COUNT(a.appointment_id) AS total_appointments,
       SUM(CASE WHEN a.status = 'Completed' THEN 1 ELSE 0 END) AS completed
FROM Doctors d
JOIN Staff s ON s.staff_id = d.staff_id
LEFT JOIN Appointments a ON a.doctor_id = d.doctor_id
GROUP BY s.staff_id, s.first_name, s.last_name, d.specialization
ORDER BY total_appointments DESC;

