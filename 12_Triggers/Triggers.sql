USE hospital_management;

-- Simple trigger: update billing status after a payment insert
DELIMITER //

CREATE TRIGGER trg_payments_after_insert
AFTER INSERT ON Payments
FOR EACH ROW
BEGIN
  DECLARE total DECIMAL(12,2);
  DECLARE paid DECIMAL(12,2);

  SELECT total_amount INTO total
  FROM Billing
  WHERE bill_id = NEW.bill_id;

  SELECT COALESCE(SUM(amount), 0) INTO paid
  FROM Payments
  WHERE bill_id = NEW.bill_id;

  UPDATE Billing
  SET status =
    CASE
      WHEN paid >= total THEN 'Paid'
      WHEN paid > 0 AND paid < total THEN 'Partially Paid'
      ELSE status
    END
  WHERE bill_id = NEW.bill_id;
END //

DELIMITER ;

