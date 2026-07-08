USE hospital_management;

-- Revenue by month (billed vs paid)
SELECT DATE_FORMAT(b.bill_date, '%Y-%m') AS year_month,
       SUM(b.total_amount) AS total_billed,
       SUM(COALESCE(p.amount, 0)) AS total_paid
FROM Billing b
LEFT JOIN Payments p ON p.bill_id = b.bill_id
GROUP BY DATE_FORMAT(b.bill_date, '%Y-%m')
ORDER BY year_month;

