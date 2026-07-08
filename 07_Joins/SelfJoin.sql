USE hospital_management;

-- Self join example (simple): staff pairs in the same department
SELECT CONCAT(s1.first_name, ' ', s1.last_name) AS staff_member_1,
       CONCAT(s2.first_name, ' ', s2.last_name) AS staff_member_2,
       d.name AS department
FROM Staff s1
JOIN Staff s2 ON s1.department_id = s2.department_id AND s1.staff_id < s2.staff_id
JOIN Departments d ON d.department_id = s1.department_id
ORDER BY d.name, staff_member_1, staff_member_2;

