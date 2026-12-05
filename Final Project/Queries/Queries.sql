-- Query Number 1 (INSERT):

INSERT INTO matches (match_id, competition_name, stadium_name, home_team, away_team, match_date, attendance, home_goals, away_goals)
VALUES
    (56, 'Premier League', 'Etihad Stadium', 'Manchester City', 'Manchester United', '2025-04-06', 52800, 2, 1),
    (57, 'Premier League', 'Anfield', 'Liverpool FC', 'Arsenal FC', '2025-05-04', 60500, 2, 2),
    (58, 'La Liga', 'Riyadh Air Metropolitano', 'Atletico Madrid', 'FC Barcelona', '2025-01-19', 69500, 1, 1),
    (59, 'Serie A', 'Allianz Stadium Turin', 'Juventus', 'Inter Milan', '2025-03-16', 40900, 0, 1);

-- Query Number 1 (check the rows):

SELECT * 
FROM matches 
ORDER BY match_id DESC LIMIT 5;

-- Query Number 2:

SELECT c.country,
	COUNT(s.stadium_name) AS total_stadiums,
	ROUND(AVG(s.capacity)) AS avg_capacity,
	MAX(s.capacity) AS largest_capacity
FROM countries c
JOIN stadiums s ON s.country_id = c.country_id
WHERE c.continent = 'South America'
GROUP BY c.country
ORDER BY avg_capacity DESC;

-- Query Number 3:

SELECT m.competition_name,
       m.home_team,
       m.away_team,
       m.match_date,
       s.stadium_name,
       s.capacity
FROM matches m
JOIN stadiums s ON s.stadium_name = m.stadium_name
WHERE m.competition_name = 'Copa Libertadores'
ORDER BY m.match_date;

-- Query Number 4:

SELECT t.team_name,
       c.country,
       SUM(tt.titles_won) AS total_titles
FROM teams t
JOIN team_trophies tt ON tt.team_name = t.team_name
JOIN countries c      ON c.country_id = t.country_id
GROUP BY t.team_name, c.country
HAVING SUM(tt.titles_won) >= 10
ORDER BY total_titles DESC;

-- Query Number 5:

SELECT co.competition_name,
       COUNT(*)                    AS matches_played,
       ROUND(AVG(m.attendance), 0) AS avg_attendance,
       MAX(m.attendance)           AS max_attendance
FROM matches m
JOIN competitions co ON co.competition_name = m.competition_name
GROUP BY co.competition_name
ORDER BY avg_attendance DESC
LIMIT 10;