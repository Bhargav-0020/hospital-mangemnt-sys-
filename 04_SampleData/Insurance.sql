USE hospital_management;

INSERT INTO Insurance (provider_name, provider_phone) VALUES
('CareShield Insurance', '1800-111-100'),
('HealthPrime Assurance', '1800-222-200');

INSERT INTO PatientInsurance (patient_id, insurance_id, policy_number, valid_from, valid_to) VALUES
(1, 1, 'CS-DEL-2024-0001', '2024-01-01', '2027-12-31'),
(3, 2, 'HP-MH-2025-0042', '2025-04-01', '2026-03-31');

