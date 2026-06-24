-- FIFA 24 Player Stats Analysis
-- Tool: SQLite | Dataset: Kaggle FIFA 24 Player Stats
-- Author: Javeria Riaz

-- Explore the data
SELECT * FROM "player_stats-selected-columns" LIMIT 10;

-- Check all column names
PRAGMA table_info("player_stats-selected-columns");

-- Q1: Which countries have the most players in FIFA 24?
SELECT country, COUNT(*) as total_players
FROM "player_stats-selected-columns"
GROUP BY country
ORDER BY total_players DESC
LIMIT 10;

-- Q2: Which clubs have the highest average ball control? (all clubs)
SELECT club, COUNT(*) as total_players, ROUND(AVG(ball_control), 2) as avg_ball_control
FROM "player_stats-selected-columns"
GROUP BY club
ORDER BY avg_ball_control DESC
LIMIT 10;

-- Q3: Which clubs have the highest average ball control? (min 5 players)
SELECT club, COUNT(*) as total_players, ROUND(AVG(ball_control), 2) as avg_ball_control
FROM "player_stats-selected-columns"
GROUP BY club
HAVING total_players >= 5
ORDER BY avg_ball_control DESC
LIMIT 10;

-- Q4: Which countries produce the most technically skilled players?
SELECT country, ROUND(AVG(dribbling), 2) as avg_dribbling,
ROUND(AVG(ball_control), 2) as avg_ball_control, COUNT(*) as total_players
FROM "player_stats-selected-columns"
GROUP BY country
HAVING total_players >= 50
ORDER BY avg_dribbling DESC
LIMIT 10;

-- Q5: Who are the top 10 best dribblers in FIFA 24?
SELECT player, country, dribbling, ball_control, age, club
FROM "player_stats-selected-columns"
ORDER BY dribbling DESC
LIMIT 10;