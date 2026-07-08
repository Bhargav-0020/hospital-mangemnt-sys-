USE hospital_management;

-- Billing for completed appointments
INSERT INTO Billing (patient_id, appointment_id, admission_id, bill_date, total_amount, status) VALUES
(1, 1, NULL, '2026-07-05 10:40:00', 900.00, 'Partially Paid'),
(2, 2, NULL, '2026-07-06 12:10:00', 650.00, 'Paid');

-- Billing for an admission
INSERT INTO Billing (patient_id, appointment_id, admission_id, bill_date, total_amount, status) VALUES
(3, NULL, 1, '2026-07-03 09:00:00', 12000.00, 'Unpaid');

