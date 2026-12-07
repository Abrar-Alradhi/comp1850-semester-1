-- W2
SELECT m.first_name, m.last_name, COUNT(*) AS num_of_trips 
FROM members m JOIN trips t ON m.member_id = t.member_id 
GROUP BY m.member_id, m.first_name, m.last_name
HAVING COUNT(*)>10 ORDER BY num_of_trips DESC, m.last_name ASC; 