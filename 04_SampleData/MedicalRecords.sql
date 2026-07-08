USE hospital_management;

INSERT INTO MedicalRecords (patient_id, appointment_id, admission_id, diagnosis, notes, recorded_at) VALUES
(1, 1, NULL, 'Suspected mild gastritis', 'Advised ECG + basic blood work. Lifestyle advice provided.', '2026-07-05 10:25:00'),
(2, 2, NULL, 'Viral fever', 'Hydration, rest, monitor temperature. Return if symptoms worsen.', '2026-07-06 11:55:00'),
(3, NULL, 1, 'Knee ligament strain', 'Physio consult. Pain management started.', '2026-07-02 15:30:00');

