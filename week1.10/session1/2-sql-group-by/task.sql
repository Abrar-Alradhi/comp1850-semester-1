SELECT restaurant_id, COUNT(*) AS total_orders FROM menu_items;
SELECT restaurant_id, COUNT(*) AS total_items FROM menu_items GROUP BY restaurant_id;

--Q1. How many restaurants are there of each cuisine?
SELECT cuisine, COUNT(*) AS total_restaurants FROM restaurants GROUP BY cuisine;
--Q2. How many menu items does each restaurant offer? Show the restaurant_id and the count.
SELECT restaurant_id, COUNT(*) AS items_per_restaurant FROM menu_items GROUP BY restaurant_id;
--Q3. What is the average menu item price at each restaurant?
SELECT restaurant_id, ROUND(AVG(price),2) AS avg_price FROM menu_items GROUP BY restaurant_id;

SELECT restaurant_id, MAX(price) AS highest_price FROM menu_items GROUP BY restaurant_id LIMIT 1;

--Q5. How many orders are there of each status?
SELECT status, COUNT(*) AS status_count FROM orders GROUP BY status;

SELECT restaurant_id, COUNT(*), COUNT(driver_id) AS total_drivers FROM orders GROUP BY restaurant_id;

--because a customer has many orders, and if we do that we need to place nany order is in the customer table, the other way around is better