-- SECTION A: Date And Time

select strftime('%Y-%m', signup_date) as month,
count(*) as signups
from users
group by month;

select strftime('%Y-%m', pay_date) as month,
sum(amount) as total_amount
from payments
group by month;

select full_name, julianday(cancel_date) - julianday(signup_date) as days_stayed
from users
where cancel_date is not null
order by days_stayed desc;

select plan, round(avg(age),2) as avg_age_in_plans
from users
group by plan;

