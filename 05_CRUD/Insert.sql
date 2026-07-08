USE hospital_management;

-- Insert a new patient
INSERT INTO Patients (first_name, last_name, date_of_birth, gender, phone, email, city, state)
VALUES ('Ishita', 'Gupta', '1995-05-19', 'Female', '9876500099', 'ishita.gupta@example.com', 'Delhi', 'Delhi');

-- Insert a new appointment for the new patient (replace IDs if needed)
INSERT INTO Appointments (patient_id, doctor_id, appointment_datetime, status, reason)
VALUES (6, 1, '2026-07-10 12:00:00', 'Scheduled', 'Routine consultation');

