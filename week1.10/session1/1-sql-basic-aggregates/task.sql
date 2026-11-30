--How many restaurants does Leeds Eats hav
SELECT COUNT(*) AS total_restaurants FROM restaurants;
--30

--2. cheapest and most expensive menu items
SELECT MAX(price) AS highest_price FROM menu_items; --15.99

SELECT MIN(price) AS lowest_price FROM menu_items;--3.5

--3. Average rating of all orders
SELECT ROUND(AVG(rating), 1 )AS avg_rating FROM reviews; --3.8

--4. Number of vegetarian dishes
SELECT COUNT(*) AS vegetarian_dishes FROM menu_items WHERE is_vegetarian = 1;
--144
--5. Total delivery fees
SELECT ROUND(SUM(delivery_fee), 2) AS total_delivery_fees FROM orders;-3083.24 │

--6. Number of orders in November 2026
SELECT COUNT(*) AS orders_in_november FROM orders WHERE order_time BETWEEN '2026-11-01' AND '2026-11-30';

--7. Total number of customers
SELECT COUNT(*) AS total_customers FROM customers;
SELECT COUNT(phone) AS total_customers FROM customers;

