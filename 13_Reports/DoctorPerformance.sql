USE hospital_management;

-- Doctor performance (revenue + completion rate)
SELECT CONCAT(s.first_name, ' ', s.last_name) AS doctor_name,
       d.specialization,
       COUNT(a.appointment_id) AS total_appointments,
       SUM(CASE WHEN a.status = 'Completed' THEN 1 ELSE 0 END) AS completed_appointments,
       ROUND(
         (SUM(CASE WHEN a.status = 'Completed' THEN 1 ELSE 0 END) / NULLIF(COUNT(a.appointment_id), 0)) * 100,
         2
       ) AS completion_rate_pct,
       COALESCE(SUM(b.total_amount), 0) AS total_billed
FROM Doctors d
JOIN Staff s ON s.staff_id = d.staff_id
LEFT JOIN Appointments a ON a.doctor_id = d.doctor_id
LEFT JOIN Billing b ON b.appointment_id = a.appointment_id
GROUP BY s.staff_id, s.first_name, s.last_name, d.specialization
ORDER BY total_billed DESC;

