USE hospital_management;

-- Grant permissions to roles (templates)
GRANT SELECT, INSERT, UPDATE, DELETE ON hospital_management.* TO 'role_hms_app';
GRANT SELECT ON hospital_management.* TO 'role_hms_readonly';

-- Assign roles to users
GRANT 'role_hms_app' TO 'hms_app'@'localhost';
GRANT 'role_hms_readonly' TO 'hms_readonly'@'localhost';

SET DEFAULT ROLE 'role_hms_app' TO 'hms_app'@'localhost';
SET DEFAULT ROLE 'role_hms_readonly' TO 'hms_readonly'@'localhost';

