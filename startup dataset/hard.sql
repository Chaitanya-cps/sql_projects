#21.	Calculate total funding per industry vertical and rank them (highest to lowest).
select Industry_Vertical as industries,sum(amount) as total_funding
from startup
group by Industry_Vertical
order by total_funding desc;

# 22.	Find the top 3 investors based on total investment amount.
select Investors_Name as name,sum(Amount) as total_funding
from startup
group by name
order by total_funding desc
limit 3;

#23.	Find which investment type has the highest average funding.
select InvestmentnType,round(avg(Amount)) as avrage_fund
from startup
group by InvestmentnType
order by avrage_fund desc;

#24.	Show startups that received funding from Tiger Global Management.
select * from startup
where Investors_Name like "Tiger%";

# 25.	Find the city that received the highest total funding.
select City_Location,sum(Amount) as total
from startup
group by City_Location
order by total desc;

#26.	Find the most funded sub-vertical in the dataset.
select SubVertical,sum(amount) as total
from startup
group by SubVertical
order by total desc
limit 1;

#27.	Using a subquery, find startups whose funding is above overall average.
select * from startup
where amount>(
select avg(amount) from startup);

# 28.	Find the top 5 industries with highest startup count and their total funding.
select Industry_Vertical,count(*) startup_count,sum(amount) total
from startup
group by Industry_Vertical
order by total desc
limit 5;

# 29.	Identify duplicate startup entries (same startup funded more than once).
select Startup_Name,count(amount) funding_count
from startup
group by Startup_Name
having funding_count>1;

select Startup_Name,count(Startup_Name) funding_count
from startup
group by Startup_Name
having funding_count>1;

