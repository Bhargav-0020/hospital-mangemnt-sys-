USE hospital_management;

-- Update appointment status
UPDATE Appointments
SET status = 'Completed'
WHERE appointment_id = 3;

-- Update pharmacy stock after dispensing (example)
UPDATE Pharmacy
SET quantity_in_stock = quantity_in_stock - 10,
    last_updated = CURRENT_TIMESTAMP
WHERE medicine_id = 1;

