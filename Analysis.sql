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
  from users as u
  	join payments as p		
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
select s.show_id, s.title, s.genre,
count(v.show_id) as number_of_plays
from views as v
	join shows as s 
		on s.show_id = v.show_id
group by v.show_id, s.title)

select *
from plays_per_show
where number_of_plays > (select avg(number_of_plays) from plays_per_show)
order by number_of_plays desc;

-- Q8:  Build a CTE that gives each user's total watch time, then return the single most engaged
user in each country.

with user_watch_time as(
select u.user_id, u.full_name, u.country, u.plan,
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


-- SECTION C: Window Function(Ranking)

-- Q9: Rank all shows by number of plays using RANK(), most-played first.

with show_popularity as(
select s.show_id, s.title, s.genre,
count(v.show_id) as number_of_plays
from views as v
	join shows as s
		on v.show_id = s.show_id
group by v.show_id, s.title)
        
select * ,
rank() 
over(order by number_of_plays desc)
as plays_rank
from show_popularity;

-- Q10:  Using ROW_NUMBER() and PARTITION BY, find the most-watched show in each genre.

with show_watch_total as(
select s.show_id, s.title, s.genre,
sum(v.minutes_watched) as total_minutes_watched
from views as v
	join shows as s
		on v.show_id = s.show_id
group by v.show_id, s.title, s.genre),

ranked_show as(
select *,
row_number() over(
partition by genre
order by total_minutes_watched desc)
as show_rank
from show_watch_total)

select * 
from ranked_show
where show_rank = 1;

-- 	Q11:  Rank users WITHIN their plan by total watch time, highest first. Show plan, name, total,
and the rank.

with user_watch_totals as(
select u.user_id, u.full_name, u.plan,
sum(minutes_watched) as total_watch_time
from views as v
	join users as u
		on v.user_id = u.user_id
group by v.user_id, u.full_name, u.plan),

ranked_users as(
select *,
rank() over(
partition by plan 
order by total_watch_time desc)
as plan_rank
from user_watch_totals)

select * from ranked_users;

-- Q12: Show each show's plays as a percentage of ALL plays, using SUM(...) OVER () as the
denominator. Most-played first.

with counts_of_shows as(
select s.show_id, s.title, 
count(v.show_id) as number_of_plays
from views as v
	join shows as s
		on v.show_id = s.show_id
group by v.show_id, s.title
order by number_of_plays desc)

select *, 
round(100.0 * number_of_plays / sum(number_of_plays) over(), 2)
as show_plays_percentage
from counts_of_shows;

-- Q13: Use NTILE(4) to split users into four engagement quartiles by total watch time. Show
name, total, and quartile.

with user_watch_totals as(
select u.user_id, u.full_name, 
sum(v.minutes_watched) as total_minutes_watched
from views as v
	join users as u
		on u.user_id = v.user_id
group by v.user_id, u.full_name)

select *,
ntile(4) over(
order by total_minutes_watched desc)
as user_engagement_quartile
from user_watch_totals;


-- SECTION C: Window Function (trends over time)

--Q14:  Show monthly revenue AND a running (cumulative) total of revenue, earliest month
first.

with total_monthly_revenue as(
select strftime('%Y-%m', pay_date) as months,
sum(amount) as monthly_revenue
from payments 
group by months)

select *,
sum(monthly_revenue) over(
order by months asc)
as revenue_running_total
from total_monthly_revenue;

--Q15:  Show the number of signups per month and the month-over-month change using
LAG().

with monthly_signups as(
select strftime('%Y-%m', signup_date) as months,
count(signup_date) as number_of_signups
from users
group by months),
  
previous_signups as(
select *,
lag(number_of_signups) over(
order by months asc) as previous_months
from monthly_signups)
   
select *,
number_of_signups - previous_months
as change
from previous_signups;

-- Q16:  Show monthly revenue and the percentage change from the previous month using
LAG().

 
with monthly_revenue as(
select strftime('%Y-%m', pay_date) as months,
sum(amount) as total_amount
from payments
group by months),

previous_monthly_revenue as(
select *,
lag(total_amount) over(
order by months asc) as previous_total_amount
from monthly_revenue)

select *,
round(100.0 * (total_amount - previous_total_amount) / previous_total_amount,2)
as monthly_revenue_change_percentage
from previous_monthly_revenue;

--Q17:  For user_id 1, list their views in date order and the number of days since their previous
view, using LAG() on watch_date.

with user_views as(
select user_id, show_id, 
watch_date as current_watch_date
from views
where user_id = 1),

views_with_previous_date as(
select *,
lag(current_watch_date) over(
order by current_watch_date asc)
as previous_watch_date
from user_views)

select *,
julianday(current_watch_date) - julianday(previous_watch_date)
as number_of_days_sice_previous_view
from views_with_previous_date;

-- SECTION E: Cohort and Retention

--Q18:  Group users by their signup month (their 'cohort'). For each cohort show: total users,
how many are still active, and the retention percentage. 

with cohort_metrics as(
select 
strftime('%Y-%m', signup_date) as cohort,
count(user_id) as total_users,
sum(
	case
		when cancel_date is null then 1
        else 0
	end) as number_of_active_users
from users
group by cohort)

select * ,
round(100.0 * number_of_active_users / total_users, 2)
as retention_percentage
from cohort_metrics;

-- Q19:  Which signup-month cohort has the best retention percentage? Which has the worst?
Return them ordered by retention.

**Best retention percentage**
with cohort_metrics as(
select 
strftime('%Y-%m', signup_date) as cohort,
count(user_id) as total_users,
sum(
	case
		when cancel_date is null then 1
        else 0
	end) as number_of_active_users
from users
group by cohort)

select * ,
round(100.0 * number_of_active_users / total_users, 2)
as retention_percentage
from cohort_metrics
order by retention_percentage desc limit 1;

** Worst retention percentage**
with cohort_metrics as(
select 
strftime('%Y-%m', signup_date) as cohort,
count(user_id) as total_users,
sum(
	case
		when cancel_date is null then 1
        else 0
	end) as number_of_active_users
from users
group by cohort)

select * ,
round(100.0 * number_of_active_users / total_users, 2)
as retention_percentage
from cohort_metrics
order by retention_percentage asc limit 1;

-- Q20
-- Business Question: Which subscribers cancelled their subscription 
-- without ever watching any content on StreamFlix
-- This analysis helps StreamFlix identify subscribers who cancelled 
-- before enganging with any content on the platform. Management can use this
-- information to investigate possible onboarding issues, improve the new-user
-- experience and introduce targeted engagement strategies to encourage
-- subscribers to explore available content. This could help reduce early
-- cancellation and improve customer retention

select u.user_id, u.full_name, u.plan
from users as u
	left join views as v
    on v.user_id = u.user_id
where cancel_date is not null and v.user_id is null;

### Additional Analysis: Subscribers Who Cancelled Without Watching

**Finding:**

-- The analysis identified six subscribers who cancelled their subscriptions without 
-- watching any content on StreamFlix. All six subscribers were on the Basic plan.

**Business Recommendation:**

-- StreamFlix management should investigate why these subscribers cancelled without engaging with the platform.
-- Customer surveys could help identify whether the cancellations were related to content preferences, 
-- difficulties navigating the platform, technical issues or other factors.

-- Management should also review the Basic plan's content offering and onboarding experience 
-- to determine whether new subscribers are finding value in the service.

**Business Impact:**

-- Understanding why subscribers leave without using the platform could help StreamFlix improve customer onboarding, 
-- increase content engagement and reduce early subscription cancellations.



