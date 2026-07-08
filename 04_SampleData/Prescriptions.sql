USE hospital_management;

-- Prescriptions tied to completed appointments
INSERT INTO Prescriptions (appointment_id, patient_id, doctor_id, prescribed_at) VALUES
(1, 1, 1, '2026-07-05 10:20:00'),
(2, 2, 3, '2026-07-06 11:50:00');

INSERT INTO PrescriptionItems (prescription_id, medicine_id, dosage, frequency, duration_days, quantity) VALUES
(1, 1, '500mg', 'Twice a day', 3, 6),
(1, 4, '10mg', 'Once a day', 5, 5),
(2, 1, '500mg', 'Thrice a day', 2, 6),
(2, 5, '1 sachet', 'After each loose stool', 2, 6);

