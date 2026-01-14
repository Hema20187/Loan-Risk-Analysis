-- Distribution of loans by risk
SELECT risk_flags, COUNT(*) AS loan_count
FROM risk_analysis
GROUP BY risk_flags;

-- High-risk loans by grade
SELECT l.grade, COUNT(*) AS high_risk_loans
FROM loans l
JOIN risk_analysis r ON l.loan_id = r.loan_id
WHERE r.risk_flags = 'High'
GROUP BY l.grade;

--high risk loans by state
select c.addr_state,count(*) as cnt from customers c join loans l on c.customer_id = l.customer_id 
join risk_analysis r on l.loan_id = r.loan_id where r.risk_flags = 'High' group by c.addr_state order by cnt desc

