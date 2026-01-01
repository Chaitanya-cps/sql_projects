# 8. Directors with highest average-rated movies.
select Director, avg(Rating) rating from movies
group by Director
order by rating desc;

# 9. Top 10 movies by number of votes.
select * from movies 
order by Votes desc
limit 10;

# 10.how many movies where rating is above yearly average.
select Year,count(rating) from movies m
where Rating>(
select avg(Rating) from movies)
group by year;

# 11. Find year-wise trend of average rating (Rating ↑ or ↓).
select year,avg(Rating) from movies
group by Year
order by year;

# 12. List all movies having more than 1 genre.
select * from movies
where Genre like "%,%";

# 13. Extract primary genre (first genre before comma) and count movies by primary genre.
SELECT 
TRIM(SUBSTRING_INDEX(Genre, ',', 1)) AS PrimaryGenre,
COUNT(*) AS CountMovies
FROM movies
GROUP BY PrimaryGenre
ORDER BY CountMovies DESC;

# 14. Actors appearing in the most number of movies.
select 
trim(substring_index(Actors,",",1)) as actor,
count(*) as counts
from movies
group by actor
order by counts desc;


