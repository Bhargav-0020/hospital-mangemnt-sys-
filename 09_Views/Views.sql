USE hospital_management;

-- View: appointment summary
CREATE OR REPLACE VIEW vw_appointment_summary AS
SELECT a.appointment_id,
       a.appointment_datetime,
       a.status,
       CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
       CONCAT(s.first_name, ' ', s.last_name) AS doctor_name,
       d.specialization
FROM Appointments a
JOIN Patients p ON p.patient_id = a.patient_id
JOIN Doctors d ON d.doctor_id = a.doctor_id
JOIN Staff s ON s.staff_id = d.staff_id;

-- View: billing with payments and balance
CREATE OR REPLACE VIEW vw_billing_balance AS
SELECT b.bill_id,
       b.patient_id,
       b.bill_date,
       b.total_amount,
       COALESCE(SUM(p.amount), 0) AS total_paid,
       (b.total_amount - COALESCE(SUM(p.amount), 0)) AS balance,
       b.status
FROM Billing b
LEFT JOIN Payments p ON p.bill_id = b.bill_id
GROUP BY b.bill_id, b.patient_id, b.bill_date, b.total_amount, b.status;

