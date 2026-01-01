# 1. List all movies released in year 2016 .
select * from movies 
where year = 2016; 

# 2. Find the top 10 movies with the highest rating.
select * from movies
order by Rating desc
limit 10;

# 3. Count how many movies each director has directed.
select director,count(*) as mov_count
from movies
group by director;

# 4. Get all movies which belong to the ‘Drama’ genre.
select * from movies
where Genre like "%Drama%";

# 5. Find movies having runtime more than 120 minutes.
select *  from movies 
where Runtime >120;

# 6. Show average rating of all movies.
select avg(Rating) from movies;

# 7. Count movies per year.
select year,count(*) from movies
group by year
order by year desc;







