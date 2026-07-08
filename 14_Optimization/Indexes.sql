USE hospital_management;

-- Helpful indexes for common query patterns
CREATE INDEX idx_appointments_patient_datetime ON Appointments (patient_id, appointment_datetime);
CREATE INDEX idx_appointments_doctor_datetime ON Appointments (doctor_id, appointment_datetime);
CREATE INDEX idx_billing_patient_date ON Billing (patient_id, bill_date);
CREATE INDEX idx_payments_bill_paidat ON Payments (bill_id, paid_at);
CREATE INDEX idx_medical_records_patient_time ON MedicalRecords (patient_id, recorded_at);

