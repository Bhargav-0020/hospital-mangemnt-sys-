USE hospital_management;

-- Admit one patient for inpatient care
INSERT INTO Admissions (patient_id, attending_doctor_id, room_id, admitted_at, discharged_at, status)
VALUES
(3, 2, 3, '2026-07-02 14:00:00', NULL, 'Admitted');

