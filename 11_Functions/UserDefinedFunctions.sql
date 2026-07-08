USE hospital_management;

-- MySQL function examples
DELIMITER //

CREATE FUNCTION fn_patient_full_name(p_patient_id INT)
RETURNS VARCHAR(120)
DETERMINISTIC
READS SQL DATA
BEGIN
  DECLARE full_name VARCHAR(120);

  SELECT CONCAT(first_name, ' ', last_name)
  INTO full_name
  FROM Patients
  WHERE patient_id = p_patient_id;

  RETURN full_name;
END //

CREATE FUNCTION fn_bill_balance(p_bill_id INT)
RETURNS DECIMAL(12,2)
DETERMINISTIC
READS SQL DATA
BEGIN
  DECLARE total DECIMAL(12,2);
  DECLARE paid DECIMAL(12,2);

  SELECT total_amount INTO total FROM Billing WHERE bill_id = p_bill_id;
  SELECT COALESCE(SUM(amount), 0) INTO paid FROM Payments WHERE bill_id = p_bill_id;

  RETURN (total - paid);
END //

DELIMITER ;

