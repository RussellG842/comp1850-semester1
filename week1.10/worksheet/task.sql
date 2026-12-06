-- sqlite3 aire_bikes.db
-- SELECT * FROM members; | `member_id`, `first_name`, `last_name`, `membership`, `joined` |
-- SELECT * FROM bikes; | `bike_id`, `bike_type`, `year_added` |
-- SELECT * FROM stations; | `station_id`, `name`, `area`, `capacity` |
-- SELECT * FROM trips; | `trip_id`, `member_id`, `bike_id`, `start_station`, `end_station`, `start_time`, `duration_mins`, `cost` |

-- W1
SELECT 
    m.membership AS membership_type, 
    COUNT(*) AS trips_taken,
    ROUND(SUM(t.cost), 2) AS total_trip_cost
FROM members m JOIN trips t ON m.member_id = t.member_id
GROUP BY membership
ORDER BY trips_taken DESC;

-- W2
SELECT 
    m.first_name AS first_name,
    m.last_name AS last_name,
    COUNT(*) AS trips_taken
FROM members m JOIN trips t ON m.member_id = t.member_id
GROUP BY m.first_name, m.last_name
HAVING COUNT(*) > 10
ORDER BY trips_taken DESC, m.last_name ASC;

-- W3
SELECT
	t.trip_id,
    m.last_name,
    s.name AS station_name,
    t.duration_mins
FROM trips t JOIN members m ON t.member_id = m.member_id
JOIN stations s ON t.start_station = s.station_id
WHERE t.duration_mins > 60
ORDER BY t.duration_mins DESC;

-- W4
SELECT
	s.name AS station_name,
	COUNT(*) AS trips_starting_in_november
FROM stations s JOIN trips t ON s.station_id = t.start_station
WHERE start_time LIKE '2026-11%'
GROUP BY s.name
HAVING COUNT(*) > 5 
ORDER BY trips_starting_in_november DESC, s.name ASC;

-- W5
SELECT
	m.last_name,
	ROUND(SUM(t.cost), 2) AS [50+_trip_total_using_electric_bikes]
FROM members m JOIN trips t ON m.member_id = t.member_id
JOIN bikes b on t.bike_id = b.bike_id
WHERE b.bike_type = 'electric'
GROUP BY m.last_name
HAVING SUM(t.cost) > 50
ORDER BY cost DESC;
