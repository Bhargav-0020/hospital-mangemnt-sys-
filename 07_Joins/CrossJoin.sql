USE hospital_management;

-- Cross join: combine two small sets (use carefully!)
SELECT d.name AS department, r.room_type
FROM Departments d
CROSS JOIN (
  SELECT DISTINCT room_type FROM Rooms
) r
ORDER BY d.name, r.room_type;

