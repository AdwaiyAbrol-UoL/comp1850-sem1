--1)
SELECT COUNT(*)
FROM restaurants;

--2)
SELECT MAX(price), MIN(price)
FROM menu_items;

--3)
SELECT ROUND(AVG(rating), 2) AS avg_rating 
FROM reviews;

--4)
SELECT COUNT(*)
FROM menu_items
WHERE is_vegetarian = 1;

--5)
SELECT SUM(delivery_fee)
FROM orders;

--6)
SELECT COUNT(*)
FROM orders
WHERE order_time LIKE '2026-11%';

--7) : The two numbers won't be the same. COUNT(*) counts all rows, while COUNT(phone) counts only the rows where the phone column is not NULL. So, the difference between the two counts is the customers who have no phone number listed in the database.
SELECT COUNT(*), COUNT(phone)
FROM customers;