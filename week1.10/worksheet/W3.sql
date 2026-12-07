-- W3
SELECT t.trip_id, m.last_name, s.name AS station_name, t.duration_mins
FROM trips t JOIN members m ON t.member_id=m.member_id
JOIN stations s 
ON s.station_id = t.start_station
WHERE t.duration_mins> 60 
ORDER BY t.duration_mins DESC;