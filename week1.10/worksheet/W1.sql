-- W1
SELECT m.membership, COUNT(*) AS num_of_trips, SUM(ROUND(t.cost, 2)) AS total_cost
FROM members m 
JOIN trips t 
ON m.member_id = t.member_id
GROUP BY m.membership
ORDER BY num_of_trips DESC;