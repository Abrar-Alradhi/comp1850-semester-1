SELECT rv.rating, o.restaurant_id
FROM reviews rv JOIN orders o ON rv.order_id = o.order_id


--the select starts with what we want to end up with (the resukt)
SELECT r.name, ROUND(AVG(rv.rating),1) AS average_rating
FROM reviews rv JOIN orders o ON rv.order_id = o.order_id
JOIN restaurants r ON o.restaurant_id = r.restaurant_id
GROUP BY r.name;

