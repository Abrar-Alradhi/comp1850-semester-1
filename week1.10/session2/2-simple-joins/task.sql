-- How many loyalty account holders are there in each tier? Show the tier and the count.
SELECT l.COUNT(*), r.tier_required FROM loyalty l 
JOIN reward r
 ON l.reward_id = r.reward_id 
 GROUP BY tier_required; --this is not correct

 SELECT a.tier, COUNT(*) AS num_accounts
 FROM loyalty_accounts account GROUP BY a.tier;
-- Show each order's ID next to the name of the restaurant it came from.
SELECT o.order_id, r.name FROM orders o
JOIN reward r
 ON o.restaurant_id = r.restaurant_id;

-- Show each menu item's name next to its restaurant's name.

-- Show each loyalty account's tier next to the customer's name.
SELECT l.tier, c.name FROM loyalty l 
JOIN customers c
 ON l.customer_id = c.customer_id;

-- List all orders from Italian restaurants, newest first.

-- Show every reward transaction with the reward's name instead of its ID.

-- How many menu items does each restaurant offer? Show the restaurant's name.
SELECT r.name, COUNT(*) AS num_menu_items 
FROM menu_items m
JOIN restaurant r
 ON m.menu_items = r.restaurant_id
 GROUP BY r.name;
-- How many orders has each driver delivered? Show the driver's name, busiest first.

-- Which reward has been used the most? Show its name.

-- Challenge: What is the average rating of reviews for each restaurant? Show the restaurant's name, rounded to 1 decimal place.
SELECT  order.order_id, customers.name FROM orders JOIN customers ON ORDERS.customer_id = customers.customer_id;