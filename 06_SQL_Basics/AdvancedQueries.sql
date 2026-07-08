USE hospital_management;

-- 1) Top doctors by revenue (based on appointment bills)
SELECT CONCAT(s.first_name, ' ', s.last_name) AS doctor_name,
       d.specialization,
       SUM(b.total_amount) AS revenue
FROM Billing b
JOIN Appointments a ON a.appointment_id = b.appointment_id
JOIN Doctors d ON d.doctor_id = a.doctor_id
JOIN Staff s ON s.staff_id = d.staff_id
GROUP BY s.staff_id, s.first_name, s.last_name, d.specialization
ORDER BY revenue DESC;

-- 2) Patients with no appointments
SELECT p.patient_id, CONCAT(p.first_name, ' ', p.last_name) AS patient_name
FROM Patients p
LEFT JOIN Appointments a ON a.patient_id = p.patient_id
WHERE a.appointment_id IS NULL;

-- 3) Monthly revenue trend (based on billing date)
SELECT DATE_FORMAT(b.bill_date, '%Y-%m') AS year_month,
       SUM(b.total_amount) AS billed_amount,
       SUM(COALESCE(p.amount, 0)) AS paid_amount
FROM Billing b
LEFT JOIN Payments p ON p.bill_id = b.bill_id
GROUP BY DATE_FORMAT(b.bill_date, '%Y-%m')
ORDER BY year_month;

