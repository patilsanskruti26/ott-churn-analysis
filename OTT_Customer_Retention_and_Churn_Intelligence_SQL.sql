-- OTT_Churn_and_Retention_Analysis 

-- Create the database
CREATE DATABASE IF NOT EXISTS ott_analysis;

-- Use the database
USE ott_analysis;

SELECT * FROM ott_data ;

-- 1. See first 10 rows
SELECT * FROM ott_data LIMIT 10;

-- 2. Check how many users
select count(*) total_user
from ott_data;

-- 3. Check churn distribution
select churn ,count(*) as user_count
from ott_data
group by churn;

-- 4. Check plan types
select plan_type,count(*) as plan_users
from ott_data
group by plan_type;

-- Summary of monthly fees
select min(monthly_fee) as min_fee,
       max(monthly_fee) as max_fee,
       avg(monthly_fee) as avg_fee
from ott_data;

 -- 6. Average weekly usage by churn status
select churn, avg(avg_weekly_usage_hours) as avg_usage
from ott_data
group by churn;
       
 -- 7. Average tenure by churn status
 select churn,avg(tenure_months) as avg_tenure
 from ott_data
 group by churn;
 
 -- 8. Payment failures vs churn
 select churn,sum(payment_failures) as total_payment_failure
 from ott_data
 group by churn;
 
 -- 9. Support tickets vs churn
 select churn,sum(support_tickets) as total_support_tickets
 from ott_data
 group by churn;
 
  -- 10. Which plan has highest churn rate
 select plan_type,
        sum(case when churn='Yes' then 1 else 0 end)/count(*)*100 as churn_rate_percent
from ott_data
group by plan_type 
order by churn_rate_percent desc;
 
 -- 11. Identify high-risk users ( high payment failures & low usage)
 select user_id,monthly_fee,avg_weekly_usage_hours,payment_failures,churn
 from ott_data
 where payment_failures > 2 And  avg_weekly_usage_hours < 5;
 
 
 -- 12. Average last login days for churned vs active users
 select churn,avg(last_login_days_ago) as avg_last_login
 from ott_data
 group by churn;
 
 
 
 
 
 