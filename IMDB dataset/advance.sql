# 15. Highest-rated movie for each year

select distinct Year,Rating,title,Votes from movies m1
where (Year,Rating,Votes) in (
select year,max(Rating),max(Votes) from movies m2
group by year)
order by year;

# 16. Director success score
select Director,round(sum(Rating*Votes)) as score 
from movies
group by Director
order by score desc;

# 17. Identify underrated movies
-- Movies with:
-- •	rating > 7
-- •	but votes < 20,000
-- (High rating, low popularity)
select * from movies
where Rating >7 and Votes<20000;

# 18. Movies that have both “Action” and “Comedy” genres.
select * from movies 
where Genre like "%Action%"
and Genre like "%Comedy%";

# 19. Most successful year overall
select Year,sum(Rating*Votes) as score
from movies
group by year
order by score desc;




