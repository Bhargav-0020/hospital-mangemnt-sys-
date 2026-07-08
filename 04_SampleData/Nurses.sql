USE hospital_management;

-- Link nurses to staff rows (assumes Staff inserts were executed first)
-- staff_id values below match the insertion order in Staff.sql for nurse rows.

INSERT INTO Nurses (staff_id, shift) VALUES
(4, 'Day'),
(5, 'Night');

