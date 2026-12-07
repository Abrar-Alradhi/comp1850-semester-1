--Easy, email1
SELECT r.restaurant_id, m.name FROM restaurants r LEFT JOIN order_items m 
ON r.item_id = m.item_id WHERE m.item_id IS NULL;

SELECT COUNT(o.restaurant_id) AS num_of_orders, r.name 
FROM orders o LEFT JOIN restaurants r 
ON o.restaurant_id= r.restaurant_id 
GROUP BY r.name 
ORDER BY num_of_orders DESC; -- THIS ONE IS WRONG DUE TO THE ORDER OF THE COULMN NAMES

--Medium Email 4 · Count it
SELECT  r.name, COUNT(o.restaurant_id) AS num_of_orders, FROM restaurants r LEFT JOIN orders o
ON o.restaurant_id= r.restaurant_id GROUP BY r.name ORDER BY num_of_orders DESC;

SELECT name
FROM customers
WHERE customer_id NOT IN (
SELECT referred_by
FROM customers WHERE referred_by IS NOT NULL
);