USE hospital_management;

-- Export templates (choose based on DB/tools)

-- MySQL (command-line):
-- mysql -u root -p -e "SELECT * FROM Patients" hospital_management > patients_export.tsv

-- Sample view export query:
SELECT * FROM vw_billing_balance;

