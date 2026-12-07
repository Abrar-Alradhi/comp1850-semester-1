-- W1
SELECT m.membership, COUNT(*) AS num_of_trips, SUM(ROUND(t.cost, 2)) AS total_cost
FROM members m 
JOIN trips t 
ON m.member_id = t.member_id
GROUP BY m.membership
ORDER BY num_of_trips DESC;
-- W2
SELECT m.first_name, m.last_name, COUNT(*) AS num_of_trips 
FROM members m JOIN trips t ON m.member_id = t.member_id 
GROUP BY m.member_id, m.first_name, m.last_name
HAVING COUNT(*)>10 ORDER BY num_of_trips DESC, m.last_name ASC; 
-- W3
SELECT t.trip_id, m.last_name, s.name AS station_name, t.duration_mins
FROM trips t JOIN members m ON t.member_id=m.member_id
JOIN stations s 
ON s.station_id = t.start_station
WHERE t.duration_mins> 60 
ORDER BY t.duration_mins DESC;
-- W4
SELECT s.name AS station_name, COUNT(*) AS num_of_trips
FROM stations s JOIN trips t ON s.station_id= t.start_station
WHERE t.start_time LIKE '2026-11%'
GROUP BY s.station_id, s.name
HAVING COUNT(*) > 5 
ORDER BY num_of_trips DESC, s.name ASC;
-- W5
SELECT m.last_name, ROUND(SUM(t.cost), 2) AS total_spent 
FROM members m JOIN trips t ON m.member_id = t.member_id 
JOIN bikes b ON t.bike_id = b.bike_id
WHERE b.bike_type = 'electric'
GROUP BY m.member_id, m.last_name
HAVING SUM(t.cost) > 50
ORDER BY SUM(t.cost) DESC;
--WHERE COUNT(*) > 50 
--ORDER BY total_spent DESC;