USE hospital_management;

INSERT INTO Appointments (patient_id, doctor_id, appointment_datetime, status, reason) VALUES
(1, 1, '2026-07-05 10:00:00', 'Completed', 'Chest discomfort'),
(2, 3, '2026-07-06 11:30:00', 'Completed', 'Fever and cough'),
(3, 2, '2026-07-07 16:15:00', 'Scheduled', 'Knee pain'),
(4, 3, '2026-07-08 09:00:00', 'Scheduled', 'Routine pediatric check'),
(5, 1, '2026-07-08 18:30:00', 'Cancelled', 'Follow-up visit');

