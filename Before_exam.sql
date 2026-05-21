--1
SELECT 
	count(host_country) AS number_of_wins
FROM eurovision_winners
WHERE country = 'Israel';

--2
SELECT 
	count(host_country) AS host_country
FROM eurovision_winners
WHERE host_country = country;

--3
SELECT 
	year AS winning_year,
	winner AS winner
FROM eurovision_winners
WHERE country = 'Israel';

--4
SELECT 
	min(song_length_seconds) AS shortest_winning_song
FROM song_details;

--5
SELECT *
FROM eurovision_winners e
LEFT JOIN song_details s ON e.year = s.year
ORDER BY year ASC; 

--6
SELECT
	e.song_name AS winning_song,
	e.country AS winner_country,
	s.year AS year_of_winning
FROM song_details s
INNER JOIN eurovision_winners e ON s.year = e.year
WHERE solo_performance IS True;

--7
SELECT	
	count(*)
FROM song_details
WHERE language = 'English';

--8
SELECT	
	round(avg(song_length_seconds),2) AS AVG_Length_time
FROM song_details;

--9
SELECT
	s.year
FROM song_details s
FULL OUTER JOIN eurovision_winners e ON s.year = e.year
WHERE song_name = 'Hallelujah';

--10
SELECT 
	min(s.year) AS _earliest_year,
	e.song_name AS song_name,
	e.winner AS winner
FROM song_details s
FULL OUTER JOIN eurovision_winners e ON s.year = e.year
WHERE solo_performance = False;

--11
SELECT 
	max(s.song_length_seconds) AS longest_song,
	e.song_name AS song_name,
	e.winner AS winner,
	s.year AS year
FROM song_details s
FULL OUTER JOIN eurovision_winners e ON s.year = e.year;

--12+13
SELECT
	count(country) AS number_of_wins,
	country AS country
FROM eurovision_winners
group by country
ORDER BY count(country) DESC
LIMIT 2;

--14
SELECT 
	song_name
FROM song_details s
INNER JOIN eurovision_winners e ON s.year = e.year
WHERE language = 'French';

--15
SELECT
	min(year) AS _earliest_year,
	max(year) AS latest_year
FROM eurovision_winners
WHERE country = 'Israel';

--16
SELECT
	e.song_name,
	e.country,
	s.year,
	s.song_length_seconds
FROM eurovision_winners e
FULL OUTER JOIN song_details s ON e.year = s.year
ORDER BY s.year, s.song_length_seconds DESC;

--17
SELECT	
	e.country
FROM eurovision_winners e
JOIN song_details s ON s.year = e.year
WHERE s.song_length_seconds > (SELECT avg(song_length_seconds) FROM song_details);

--18
SELECT
	min(song_length_seconds) AS shortest_song,
	song_name
FROM eurovision_winners e
JOIN song_details s ON e.year = s.year
WHERE solo_performance = True
ORDER BY song_name ASC;

--19
SELECT 
	distinct(country),
	round(avg(song_length_seconds),2)
FROM eurovision_winners e
join song_details s ON e.year = s.year
GROUP BY country;

--20
SELECT 
	song_name,
	language
FROM eurovision_winners e
join song_details s ON e.year = s.year
WHERE language IS NOT 'English';

--21
SELECT 
	genre
FROM song_details
GROUP BY genre;

--22
SELECT
	winner AS singer
FROM eurovision_winners
WHERE country IS 'Israel'
order by winner DESC
limit 1;
	