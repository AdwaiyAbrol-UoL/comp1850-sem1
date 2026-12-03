-- To un-comment the later tasks remove /* and */.

-- 1 : The error is because both orders and restaurants have a column called restaurant_id. So, just restaurant_id on its own is ambiguous. To fix it, we can use table aliases and specify which table's restaurant_id we want to use.
/*
SELECT restaurant_id, r.name
FROM orders o
JOIN restaurants r
  ON o.restaurant_id = r.restaurant_id;
  */

-- 2 : The error is because the last line joins the orders to drivers using the wrong columns. It should be o.driver_id = d.driver_id, not o.customer_id = d.driver_id.
/*
SELECT o.order_id, d.name
FROM orders o
JOIN drivers d
  ON o.customer_id = d.driver_id;
  */

-- 3 : The error is that there is no ON at all. A JOIN without ON pairs every order with every customer.
/*
SELECT o.order_id, c.name
FROM orders o
JOIN customers c;
*/


-- 4 : The error is that the ON clause is joining the wrong columns. It should be o.menu_item_id = m.item_id, not o.order_id = m.item_id.
/*
SELECT o.order_id, m.name
FROM orders o
JOIN menu_items m
  ON o.order_id = m.item_id;
  */


-- 5 : The error is that an aggregate function is being used without a GROUP BY.
/*
SELECT r.name, COUNT(*)
FROM orders o
JOIN restaurants r
  ON o.restaurant_id = r.restaurant_id;
  */
