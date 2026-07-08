USE hospital_management;

-- 1) Completed appointments with doctor specialization
SELECT a.appointment_id,
       a.appointment_datetime,
       CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
       CONCAT(s.first_name, ' ', s.last_name) AS doctor_name,
       d.specialization
FROM Appointments a
JOIN Patients p ON p.patient_id = a.patient_id
JOIN Doctors d ON d.doctor_id = a.doctor_id
JOIN Staff s ON s.staff_id = d.staff_id
WHERE a.status = 'Completed'
ORDER BY a.appointment_datetime DESC;

-- 2) Patients with insurance details (if any)
SELECT p.patient_id,
       CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
       i.provider_name,
       pi.policy_number
FROM Patients p
LEFT JOIN PatientInsurance pi ON pi.patient_id = p.patient_id
LEFT JOIN Insurance i ON i.insurance_id = pi.insurance_id
ORDER BY p.patient_id;

-- 3) Bills with total paid amount
SELECT b.bill_id,
       b.patient_id,
       b.total_amount,
       COALESCE(SUM(pay.amount), 0) AS total_paid,
       (b.total_amount - COALESCE(SUM(pay.amount), 0)) AS balance
FROM Billing b
LEFT JOIN Payments pay ON pay.bill_id = b.bill_id
GROUP BY b.bill_id, b.patient_id, b.total_amount
ORDER BY b.bill_id;

