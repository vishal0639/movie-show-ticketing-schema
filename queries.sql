-- =====================================================
-- P2 Query: List all shows on a given date at a given theatre
-- =====================================================

-- Query to list all shows on a given date at a given theatre
-- Parameters: Replace '2023-04-25' with the desired date and 1 with the desired theatre_id
-- This query returns all shows with movie details, show timings, format, and audio information

SELECT 
    s.show_id,
    m.title AS movie_title,
    m.certification,
    m.language,
    s.show_date,
    s.show_time,
    TIME_FORMAT(s.show_time, '%h:%i %p') AS show_time_formatted,
    s.format,
    s.audio_format,
    s.screen_number,
    s.available_seats,
    s.total_seats,
    s.price_per_ticket,
    t.theatre_name,
    t.location
FROM 
    `show` s
INNER JOIN 
    `movie` m ON s.movie_id = m.movie_id
INNER JOIN 
    `theatre` t ON s.theatre_id = t.theatre_id
WHERE 
    s.theatre_id = 1  -- Replace with desired theatre_id
    AND s.show_date = '2023-04-25'  -- Replace with desired date (YYYY-MM-DD format)
    AND s.is_active = TRUE
ORDER BY 
    s.show_time ASC;

-- =====================================================
-- Alternative Query: Using theatre name instead of ID
-- =====================================================

-- Query to list all shows on a given date at a given theatre (using theatre name)
SELECT 
    s.show_id,
    m.title AS movie_title,
    m.certification,
    m.language,
    s.show_date,
    s.show_time,
    TIME_FORMAT(s.show_time, '%h:%i %p') AS show_time_formatted,
    s.format,
    s.audio_format,
    s.screen_number,
    s.available_seats,
    s.total_seats,
    s.price_per_ticket,
    t.theatre_name,
    t.location
FROM 
    `show` s
INNER JOIN 
    `movie` m ON s.movie_id = m.movie_id
INNER JOIN 
    `theatre` t ON s.theatre_id = t.theatre_id
WHERE 
    t.theatre_name = 'PVR: Nexus'  -- Replace with desired theatre name
    AND s.show_date = '2023-04-25'  -- Replace with desired date (YYYY-MM-DD format)
    AND s.is_active = TRUE
ORDER BY 
    s.show_time ASC;

-- =====================================================
-- Additional Useful Queries
-- =====================================================

-- Query to get next 7 dates with show counts for a given theatre
SELECT 
    s.show_date,
    DATE_FORMAT(s.show_date, '%a %d %b') AS formatted_date,
    COUNT(DISTINCT s.movie_id) AS number_of_movies,
    COUNT(s.show_id) AS total_shows
FROM 
    `show` s
WHERE 
    s.theatre_id = 1  -- Replace with desired theatre_id
    AND s.show_date >= CURDATE()
    AND s.show_date <= DATE_ADD(CURDATE(), INTERVAL 7 DAY)
    AND s.is_active = TRUE
GROUP BY 
    s.show_date
ORDER BY 
    s.show_date ASC;

-- Query to get all movies showing at a theatre on a given date
SELECT DISTINCT
    m.movie_id,
    m.title,
    m.certification,
    m.language,
    COUNT(s.show_id) AS number_of_shows
FROM 
    `movie` m
INNER JOIN 
    `show` s ON m.movie_id = s.movie_id
WHERE 
    s.theatre_id = 1  -- Replace with desired theatre_id
    AND s.show_date = '2023-04-25'  -- Replace with desired date
    AND s.is_active = TRUE
GROUP BY 
    m.movie_id, m.title, m.certification, m.language
ORDER BY 
    m.title ASC;
