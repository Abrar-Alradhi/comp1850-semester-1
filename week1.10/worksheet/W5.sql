SELECT m.last_name, ROUND(SUM(t.cost), 2) AS total_spent 
FROM members m JOIN trips t ON m.member_id = t.member_id 
JOIN bikes b ON t.bike_id = b.bike_id
WHERE b.bike_type = 'electric'
GROUP BY m.member_id, m.last_name
HAVING SUM(t.cost) > 50
ORDER BY SUM(t.cost) DESC;