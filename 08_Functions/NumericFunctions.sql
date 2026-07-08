USE hospital_management;

-- Round medicine prices
SELECT medicine_id,
       unit_price,
       ROUND(unit_price, 0) AS price_rounded
FROM Pharmacy;

-- Calculate balance and clamp to >= 0 (example)
SELECT b.bill_id,
       b.total_amount,
       COALESCE(SUM(p.amount), 0) AS total_paid,
       GREATEST(b.total_amount - COALESCE(SUM(p.amount), 0), 0) AS balance
FROM Billing b
LEFT JOIN Payments p ON p.bill_id = b.bill_id
GROUP BY b.bill_id, b.total_amount;

