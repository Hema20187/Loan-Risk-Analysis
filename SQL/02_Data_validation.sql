-- Check NULLs
SELECT COUNT(*) FROM loans WHERE issue_date IS NULL;

SELECT COUNT(*) FROM payments WHERE last_payment_date IS NULL;

-- Check duplicates
SELECT loan_id, COUNT(*)
FROM loans
GROUP BY loan_id
HAVING COUNT(*) > 1

SELECT customer_id, COUNT(*)
FROM customers
GROUP BY customer_id
HAVING COUNT(*) > 1;

SELECT payment_id, COUNT(*)
FROM payments
GROUP BY payment_id
HAVING COUNT(*) > 1;





