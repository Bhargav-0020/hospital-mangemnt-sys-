USE hospital_management;

-- Total appointments by status
SELECT status, COUNT(*) AS total
FROM Appointments
GROUP BY status;

-- Average consultation fee by specialization
SELECT specialization, AVG(consultation_fee) AS avg_fee
FROM Doctors
GROUP BY specialization;

-- Total pharmacy stock value (rough estimate)
SELECT SUM(quantity_in_stock * unit_price) AS total_stock_value
FROM Pharmacy;

