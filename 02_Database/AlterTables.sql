USE hospital_management;

-- Examples of schema evolution (optional)

-- Add an emergency contact to patients
ALTER TABLE Patients
  ADD COLUMN emergency_contact_name VARCHAR(100) NULL,
  ADD COLUMN emergency_contact_phone VARCHAR(20) NULL;

-- Add a discharge summary note to admissions
ALTER TABLE Admissions
  ADD COLUMN discharge_summary TEXT NULL;

