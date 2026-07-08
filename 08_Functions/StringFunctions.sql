USE hospital_management;

-- Uppercase patient names
SELECT patient_id,
       UPPER(first_name) AS first_name_upper,
       UPPER(last_name) AS last_name_upper
FROM Patients;

-- Search medicines containing 'in'
SELECT medicine_id, name, strength
FROM Medicines
WHERE name LIKE '%in%';

-- Build full doctor name
SELECT d.doctor_id,
       CONCAT(s.first_name, ' ', s.last_name) AS doctor_name,
       d.specialization
FROM Doctors d
JOIN Staff s ON s.staff_id = d.staff_id;

