--1)
SELECT cuisine, COUNT(*) AS restaurant_count
FROM restaurants
GROUP BY cuisine;

--2)
SELECT restaurant_id, COUNT(*) AS items_count
FROM menu_items
GROUP BY restaurant_id;

--3)
SELECT restaurant_id, ROUND(AVG(price), 2) AS avg_price
FROM menu_items
GROUP BY restaurant_id;

--4)
SELECT restaurant_id, COUNT(*) AS items_count
FROM menu_items
GROUP BY restaurant_id
ORDER BY items_count DESC LIMIT 1;

--5)
SELECT status, COUNT(*) AS status_count
FROM orders
GROUP BY status;

--6) : NULL means orders that have not been assigned to a driver.
SELECT driver_id, COUNT(*) AS orders_count
FROM orders
GROUP BY driver_id;

--7) COUNT(*) counts all rows, while COUNT(driver_id) counts only the rows where the driver_id column is not NULL. So, the difference between the two counts is the orders that have not been assigned to a driver.
SELECT restaurant_id, COUNT(*), COUNT(driver_id) 
FROM orders 
GROUP BY restaurant_id;

--8)
SELECT r.cuisine, r.name, COUNT(m.item_id) AS n_items
FROM restaurants r
JOIN menu_items m ON m.restaurant_id = r.restaurant_id
GROUP BY r.cuisine, r.name;
