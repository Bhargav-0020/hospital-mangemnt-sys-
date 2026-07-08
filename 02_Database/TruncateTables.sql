USE hospital_management;

-- Truncate in reverse dependency order (requires temporarily disabling FK checks in some DBs)
SET FOREIGN_KEY_CHECKS = 0;

TRUNCATE TABLE Payments;
TRUNCATE TABLE Billing;
TRUNCATE TABLE PrescriptionItems;
TRUNCATE TABLE Prescriptions;
TRUNCATE TABLE MedicalRecords;
TRUNCATE TABLE Pharmacy;
TRUNCATE TABLE Medicines;
TRUNCATE TABLE PatientInsurance;
TRUNCATE TABLE Insurance;
TRUNCATE TABLE Admissions;
TRUNCATE TABLE Appointments;
TRUNCATE TABLE Rooms;
TRUNCATE TABLE Nurses;
TRUNCATE TABLE Doctors;
TRUNCATE TABLE Staff;
TRUNCATE TABLE Patients;
TRUNCATE TABLE Departments;

SET FOREIGN_KEY_CHECKS = 1;

