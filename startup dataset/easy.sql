# 1.	List all unique cities where startups received funding.
select distinct City_Location from startup
order by City_Location desc;

# 2.	Count total number of startups in the dataset.
select count(distinct Startup_Name) as "Startup Name" from startup;

# 3.	Show all unique industry verticals.
select distinct Industry_Vertical from startup;

# 4.	Find the number of startups funded in Bengaluru.
select count(*) from startup
where City_Location="Bengaluru";

# 5.	Display all startups that received Seed Round funding.
select * from startup 
where InvestmentnType like "seed%";

# 6.	List top 10 rows of the dataset.
select * from startup 
limit 10;

# 7.	Find total number of different investment types.
select count(distinct InvestmentnType) from startup;

# 8.	Show startups funded on a specific date (e.g., '09/01/2020').
select * from startup 
where Date='09-01-2020';

# 9.	List all investors who invested in FinTech startups.
select distinct Investors_Name from startup
where Industry_Vertical="FinTech";

# 10.	Find the maximum funding amount received by any startup.
set sql_safe_updates=0;
update startup
set Amount=0
where Amount="unknown";

select max(Amount) from startup;

