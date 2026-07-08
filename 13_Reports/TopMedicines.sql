USE hospital_management;

-- Top medicines by prescribed quantity
SELECT m.name,
       m.strength,
       SUM(pi.quantity) AS total_units_prescribed
FROM PrescriptionItems pi
JOIN Medicines m ON m.medicine_id = pi.medicine_id
GROUP BY m.medicine_id, m.name, m.strength
ORDER BY total_units_prescribed DESC;

