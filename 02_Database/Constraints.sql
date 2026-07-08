USE hospital_management;

-- Patients
ALTER TABLE Patients
  ADD CONSTRAINT chk_patients_gender
  CHECK (gender IN ('Male', 'Female', 'Other'));

-- Staff
ALTER TABLE Staff
  ADD CONSTRAINT chk_staff_role
  CHECK (role IN ('Doctor', 'Nurse', 'Admin', 'Technician'));

-- Appointments
ALTER TABLE Appointments
  ADD CONSTRAINT chk_appointments_status
  CHECK (status IN ('Scheduled', 'Completed', 'Cancelled', 'No-Show'));

-- Admissions
ALTER TABLE Admissions
  ADD CONSTRAINT chk_admissions_status
  CHECK (status IN ('Admitted', 'Discharged', 'Transferred'));

-- Rooms
ALTER TABLE Rooms
  ADD CONSTRAINT chk_rooms_type
  CHECK (room_type IN ('General', 'Semi-Private', 'Private', 'ICU'));

ALTER TABLE Rooms
  ADD CONSTRAINT chk_rooms_daily_rate
  CHECK (daily_rate >= 0);

-- Pharmacy
ALTER TABLE Pharmacy
  ADD CONSTRAINT chk_pharmacy_stock
  CHECK (quantity_in_stock >= 0 AND reorder_level >= 0);

ALTER TABLE Pharmacy
  ADD CONSTRAINT chk_pharmacy_price
  CHECK (unit_price >= 0);

-- Prescription items
ALTER TABLE PrescriptionItems
  ADD CONSTRAINT chk_prescription_items_numbers
  CHECK (duration_days > 0 AND quantity > 0);

-- Billing
ALTER TABLE Billing
  ADD CONSTRAINT chk_billing_status
  CHECK (status IN ('Unpaid', 'Partially Paid', 'Paid', 'Cancelled'));

ALTER TABLE Billing
  ADD CONSTRAINT chk_billing_total
  CHECK (total_amount >= 0);

-- Payments
ALTER TABLE Payments
  ADD CONSTRAINT chk_payments_amount
  CHECK (amount > 0);

ALTER TABLE Payments
  ADD CONSTRAINT chk_payments_method
  CHECK (method IN ('Cash', 'Card', 'UPI', 'BankTransfer', 'Insurance'));

