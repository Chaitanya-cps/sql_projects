# 11.	Convert “Amount in USD” into numeric format and show the average funding amount.
select round(avg(Amount)) from startup;

# 12.	Find total funding received per city.
select City_Location,sum(Amount) as total_amount
from startup
group by City_Location
order by total_amount desc;

# 13.	Find number of startups funded in each industry vertical.
select Industry_Vertical,count(*) as startup_count
from startup
group by Industry_Vertical
order by startup_count desc;

# 14.	Show the top 5 most funded startups.
select * from startup 
order by Amount desc
limit 5;

# 15.	Find startups that received more than 10 million USD.
select * from startup
where Amount >1000000;

# 16.	Find the most common startup location (city with highest count).
select City_Location,count(*) no_of_startup
from startup 
group by City_Location
order by no_of_startup desc
limit 1;

# 17.	Group startups by investment type and count them.
select InvestmentnType,count(*) as startups_count
from startup
group by InvestmentnType
order by startups_count desc;

#18.	Identify investors who invested in more than 1 startup.
select Investors_Name,count(*) investment_count
from startup
group by Investors_Name
having investment_count >1
order by investment_count desc;

#19.	Find all startups where industry vertical contains ‘E-commerce’.
select * from startup 
where Industry_Vertical like "E-c%";

# 20.	Extract month from date and count how many startups got funded per month.
select year(Date) as months,count(*) as monthly_startup
from startup
group by months;



