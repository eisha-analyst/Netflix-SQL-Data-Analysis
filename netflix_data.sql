USE netflix_database;

CREATE TABLE netflix_data( show_id  VARCHAR(10),
type VARCHAR(10), title VARCHAR(200), director VARCHAR(300),
cast TEXT, country VARCHAR(200), date_added VARCHAR(50),
release_year INT, rating VARCHAR(20), duration VARCHAR(20),
listed_in VARCHAR(200), description TEXT
);

SHOW TABLES;

SELECT *
FROM netflix_data LIMIT 10;

SELECT COUNT(*) 
FROM netflix_data;

SELECT COUNT(*) - COUNT(director) AS director_nulls,
COUNT(*) - COUNT(cast) AS cast_nulls,
COUNT(*) - COUNT(country) AS country_nulls,
COUNT(*) - COUNT(rating) AS rating_nulls
FROM netflix_data;

UPDATE netflix_data SET director = 'Unknowm' 
WHERE director IS NULL;

UPDATE netflix_data SET cast = 'Not Available' 
WHERE cast IS NULL;

UPDATE netflix_data SET country = 'Unknown' 
WHERE country IS NULL;

UPDATE netflix_data SET rating = 'Not Rated' 
WHERE rating IS NULL;

### What is the total number of 'Movies' and 'TV Shows' on Netflix?


SELECT type, COUNT(*) AS total
FROM netflix_data
GROUP BY type;

### Which country has the most Content?

SELECT country, COUNT(*) AS total
FROM netflix_data
WHERE country != 'Unknown'
GROUP BY country
ORDER BY total DESC
LIMIT 10;

#What are the Top 10 Genres?

SELECT listed_in, COUNT(*) AS total
FROM netflix_data
GROUP BY listed_in
ORDER BY total DESC
LIMIT 10;

### Who are the Top 10 Directors?

SELECT director, COUNT(*) AS total
FROM netflix_data
WHERE director != 'Unknown'
GROUP BY director
ORDER BY total DESC
LIMIT 10;

 ### How many Contents Per Rating Type?
 
SELECT rating, COUNT(*) AS total
FROM netflix_data
GROUP BY rating
ORDER BY total DESC;

### What are the Longest Movies on Netflix?

SELECT title, duration
FROM netflix_data
WHERE type = 'Movie'
ORDER BY CAST(SUBSTRING_INDEX( duration, ' ', 1) AS UNSIGNED) DESC
LIMIT 10;

 ### In Which Year was the most Content Added?


SELECT YEAR(STR_TO_DATE(date_added, '%m, %d, %Y')) AS year,
COUNT(*) AS total
 FROM netflix_data
 WHERE date_added IS NOT NULL
 GROUP BY year
 ORDER BY year DESC;
 
