SELECT rv.rating, o.restaurant_id
FROM reviews rv JOIN orders o ON rv.order_id = o.order_id


--the select starts with what we want to end up with (the resukt)
SELECT r.name, ROUND(AVG(rv.rating),1) AS average_rating
FROM reviews rv JOIN orders o ON rv.order_id = o.order_id
JOIN restaurants r ON o.restaurant_id = r.restaurant_id
GROUP BY r.name;

--1. List the rewards that cost 300 points or fewer, cheapest first.
SELECT r.name, lt.points_cost FROM rewards r JOIN loyalty_acccount lt ON  r.reward_id = lt.reward_id
WHERE points_cost >= 300;

--2. How many loyalty accounts were created in November 2026?

--3. Leeds Eats is adding a new reward: *Free garlic bread*, costing 150 points, for bronze members and above. Add it.

--4. The customer with loyalty account 5 has moved up to silver. Update their account. Run a `SELECT` before and after to check it worked.

--5. Try to set loyalty account 6's tier to `'platinum'`. What happens, and which part of the table design causes it?

--6. What is the total number of points spent across all reward transactions? And the average points per transaction, to 1 decimal place?

--7. Which tiers have more than 10 accounts? Show only those tiers.

--8. Show the names of all customers with a gold account.

--9. For each reward, show its name, how many times it has been used, and the total points spent on it. Most popular first.
