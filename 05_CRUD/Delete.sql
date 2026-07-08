USE hospital_management;

-- Delete a cancelled appointment (example)
DELETE FROM Appointments
WHERE status = 'Cancelled' AND appointment_id = 5;

