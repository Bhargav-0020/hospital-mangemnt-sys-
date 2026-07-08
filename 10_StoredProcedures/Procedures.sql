USE hospital_management;

-- MySQL stored procedure examples
DELIMITER //

CREATE PROCEDURE sp_schedule_appointment (
  IN p_patient_id INT,
  IN p_doctor_id INT,
  IN p_appt_datetime DATETIME,
  IN p_reason VARCHAR(200)
)
BEGIN
  INSERT INTO Appointments (patient_id, doctor_id, appointment_datetime, status, reason)
  VALUES (p_patient_id, p_doctor_id, p_appt_datetime, 'Scheduled', p_reason);
END //

CREATE PROCEDURE sp_record_payment (
  IN p_bill_id INT,
  IN p_amount DECIMAL(12,2),
  IN p_method VARCHAR(20),
  IN p_reference_no VARCHAR(60)
)
BEGIN
  INSERT INTO Payments (bill_id, amount, method, reference_no)
  VALUES (p_bill_id, p_amount, p_method, p_reference_no);
END //

DELIMITER ;

