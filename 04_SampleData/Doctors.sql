USE hospital_management;

-- Link doctors to staff rows (assumes Staff inserts were executed first)
-- staff_id values below match the insertion order in Staff.sql for the first 3 rows.

INSERT INTO Doctors (staff_id, license_number, specialization, consultation_fee) VALUES
(1, 'DMC-2018-10291', 'Cardiology', 800.00),
(2, 'DMC-2016-08177', 'Orthopedics', 700.00),
(3, 'DMC-2020-01152', 'Pediatrics', 600.00);

