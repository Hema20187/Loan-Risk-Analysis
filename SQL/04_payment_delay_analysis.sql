 --loans with recent activity 
with diff as(
select loan_id,last_payment_date,getdate() as today,datediff(day,last_payment_date,getdate()) as gaps from payments)
select loan_id,
case
when gaps<=365 then 'recent' else 'Stale' end as Activity
from diff

--distribution of loans across payment delay buckets (0–30, 31–90, >90)
with delay_days as(
select loan_id,last_payment_date,getdate() as today,datediff(day,last_payment_date,getdate()) as gaps from payments
)
select gaps,
case 
when gaps>= 0 and gaps <=30 then 'Low risk'
when gaps>30 and gaps<=90 then 'medium risk'
else 'High'
end as flags
from delay_days