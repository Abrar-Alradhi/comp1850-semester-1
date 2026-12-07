SELECT  r.name, COUNT(o.restaurant_id) AS num_of_orders,
 FROM restaurants r 
 LEFT JOIN orders o
ON o.restaurant_id= r.restaurant_id 
GROUP BY r.name ORDER BY num_of_orders DESC;

SELECT name FROM restaurants WHERE restaurant_id NOT IN ( 