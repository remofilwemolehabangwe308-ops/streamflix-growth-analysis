-- SECTION A: Date And Time

-- Q1: Count how many users signed up in each month. 

select strftime('%Y-%m', signup_date) as month,
count(*) as signups
from users
group by month;

-- Q2: Find the total revenue collected in each month from the payments table, earliest month
first.
  
select strftime('%Y-%m', pay_date) as month,
sum(amount) as total_amount
from payments
group by month;

-- Q3: For every cancelled user, show their name and how many days they stayed
(cancel_date minus signup_date), longest first.
  
select full_name, julianday(cancel_date) - julianday(signup_date) as days_stayed
from users
where cancel_date is not null
order by days_stayed desc;

-- Q4: For every cancelled user, show their name and how many days they stayed
(cancel_date minus signup_date), longest first.
  
select plan, round(avg(age),2) as avg_age_in_plans
from users
group by plan;


-- SECTION B: CTEs

-- Q5:  Using a CTE, list each user's total minutes watched, then return only the users who
watched MORE than the overall average.

with users_qualify as(
select v.user_id, u.full_name, 
	sum(minutes_watched) as total_minutes_watched
from views as v
	join users as u
		on v.user_id = u.user_id
group by v.user_id, full_name
order by total_minutes_watched desc)

select *
from users_qualify
where total_minutes_watched > (select avg(total_minutes_watched) from users_qualify);

-- Q6:  Using a CTE, find the total revenue per plan from the payments table, and show each
plans share as a percentage of all revenue.

with revenue_by_plan as(
  select u.plan,
  sum(p.amount) as total_revenue
  from payments as p
  	join users as users		
  		on p.user_id = u.user_id
  group by plan)
  
 select * ,
 round(
 	total_revenue * 100.0 / (select sum(total_revenue)  from  revenue_by_plan)
    ,2) as plan_revenue_percentage
from revenue_by_plan;

 -- Q7:  Using a CTE of plays-per-show, return the shows that were played more than the
average number of plays.

with plays_per_show as(
select s.show_id, s.title, 
count(v.show_id) as number_of_plays
from views as v
	join shows as s 
		on s.show_id = v.show_id
group by v.show_id, s.title
order by s.show_id asc)

select *
from plays_per_show
where number_of_plays > (select avg(number_of_plays) from plays_per_show);

-- Q8:  Build a CTE that gives each user's total watch time, then return the single most engaged
user in each country.

with user_watch_time as(
select u.user_id, u.full_name, u.country,
sum(v.minutes_watched) as total_watch_time
from views as v
	join users as u
		on v.user_id = u.user_id
group by u.user_id, u.full_name, u.country),

ranked_users as(
select *,
row_number() over(
partition by country
order by total_watch_time desc)
as user_rank
from user_watch_time)

select *
from ranked_users 
where user_rank = 1; 
