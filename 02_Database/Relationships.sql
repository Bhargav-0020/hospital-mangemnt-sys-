USE hospital_management;

-- Staff → Departments
ALTER TABLE Staff
  ADD CONSTRAINT fk_staff_department
  FOREIGN KEY (department_id) REFERENCES Departments(department_id);

-- Doctors/Nurses → Staff
ALTER TABLE Doctors
  ADD CONSTRAINT fk_doctors_staff
  FOREIGN KEY (staff_id) REFERENCES Staff(staff_id);

ALTER TABLE Nurses
  ADD CONSTRAINT fk_nurses_staff
  FOREIGN KEY (staff_id) REFERENCES Staff(staff_id);

-- Appointments → Patients/Doctors
ALTER TABLE Appointments
  ADD CONSTRAINT fk_appointments_patient
  FOREIGN KEY (patient_id) REFERENCES Patients(patient_id);

ALTER TABLE Appointments
  ADD CONSTRAINT fk_appointments_doctor
  FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id);

-- Admissions → Patients/Doctors/Rooms
ALTER TABLE Admissions
  ADD CONSTRAINT fk_admissions_patient
  FOREIGN KEY (patient_id) REFERENCES Patients(patient_id);

ALTER TABLE Admissions
  ADD CONSTRAINT fk_admissions_doctor
  FOREIGN KEY (attending_doctor_id) REFERENCES Doctors(doctor_id);

ALTER TABLE Admissions
  ADD CONSTRAINT fk_admissions_room
  FOREIGN KEY (room_id) REFERENCES Rooms(room_id);

-- Patient insurance
ALTER TABLE PatientInsurance
  ADD CONSTRAINT fk_patient_insurance_patient
  FOREIGN KEY (patient_id) REFERENCES Patients(patient_id);

ALTER TABLE PatientInsurance
  ADD CONSTRAINT fk_patient_insurance_provider
  FOREIGN KEY (insurance_id) REFERENCES Insurance(insurance_id);

-- Pharmacy inventory → Medicines
ALTER TABLE Pharmacy
  ADD CONSTRAINT fk_pharmacy_medicine
  FOREIGN KEY (medicine_id) REFERENCES Medicines(medicine_id);

-- Medical records → Patients / Appointment / Admission
ALTER TABLE MedicalRecords
  ADD CONSTRAINT fk_medical_records_patient
  FOREIGN KEY (patient_id) REFERENCES Patients(patient_id);

ALTER TABLE MedicalRecords
  ADD CONSTRAINT fk_medical_records_appointment
  FOREIGN KEY (appointment_id) REFERENCES Appointments(appointment_id);

ALTER TABLE MedicalRecords
  ADD CONSTRAINT fk_medical_records_admission
  FOREIGN KEY (admission_id) REFERENCES Admissions(admission_id);

-- Prescriptions
ALTER TABLE Prescriptions
  ADD CONSTRAINT fk_prescriptions_appointment
  FOREIGN KEY (appointment_id) REFERENCES Appointments(appointment_id);

ALTER TABLE Prescriptions
  ADD CONSTRAINT fk_prescriptions_patient
  FOREIGN KEY (patient_id) REFERENCES Patients(patient_id);

ALTER TABLE Prescriptions
  ADD CONSTRAINT fk_prescriptions_doctor
  FOREIGN KEY (doctor_id) REFERENCES Doctors(doctor_id);

ALTER TABLE PrescriptionItems
  ADD CONSTRAINT fk_prescription_items_prescription
  FOREIGN KEY (prescription_id) REFERENCES Prescriptions(prescription_id);

ALTER TABLE PrescriptionItems
  ADD CONSTRAINT fk_prescription_items_medicine
  FOREIGN KEY (medicine_id) REFERENCES Medicines(medicine_id);

-- Billing & payments
ALTER TABLE Billing
  ADD CONSTRAINT fk_billing_patient
  FOREIGN KEY (patient_id) REFERENCES Patients(patient_id);

ALTER TABLE Billing
  ADD CONSTRAINT fk_billing_appointment
  FOREIGN KEY (appointment_id) REFERENCES Appointments(appointment_id);

ALTER TABLE Billing
  ADD CONSTRAINT fk_billing_admission
  FOREIGN KEY (admission_id) REFERENCES Admissions(admission_id);

ALTER TABLE Payments
  ADD CONSTRAINT fk_payments_bill
  FOREIGN KEY (bill_id) REFERENCES Billing(bill_id);

