-- W4
SELECT s.name AS station_name, COUNT(*) AS num_of_trips
FROM stations s JOIN trips t ON s.station_id= t.start_station
WHERE t.start_time LIKE '2026-11%'
GROUP BY s.station_id, s.name
HAVING COUNT(*) > 5 
ORDER BY num_of_trips DESC, s.name ASC;