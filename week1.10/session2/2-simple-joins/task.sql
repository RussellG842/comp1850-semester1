-- SELECT * FROM reward_transactions;
-- SELECT * FROM rewards;
-- SELECT * FROM loyalty_accounts;
-- SELECT * FROM reviews;
-- SELECT * FROM order_items;
-- SELECT * FROM orders;
-- SELECT * FROM drivers;
-- SELECT * FROM menu_items;
-- SELECT * FROM restaurants;
-- SELECT * FROM customers;

-- List of every customer's name for each order that has been made
SELECT orders.order_id, customers.name
FROM orders JOIN customers
ON orders.customer_id = customers.customer_id;

-- How many loyalty account holders are there in each tier? Show the tier and the count.
4 Gold | 21 Silver | 47 bronze 
SELECT tier, COUNT(*) AS loyalty_account_holders FROM loyalty_accounts GROUP BY tier ORDER BY loyalty_account_holders DESC;

-- Show each order's ID next to the name of the restaurant it came from.
SELECT o.order_id, r.name AS restaurant
FROM orders o JOIN restaurants r
ON o.restaurant_id = r.restaurant_id;
-- restaurant_id is what both tables have in COMMON

-- Show each menu item's name next to its restaurant's name.
SELECT r.name AS restaurant, m.name AS menu_item
FROM restaurants r JOIN menu_items m
ON r.restaurant_id = m.restaurant_id;
-- restaurant_id is what both tables have in COMMON

-- Show each loyalty account's tier next to the customer's name
SELECT c.name AS customer_name, a.tier
FROM customers c JOIN loyalty_accounts a
ON c.customer_id = a.customer_id;
-- customer_id is what both tables have in COMMON

-- List all orders from Italian restaurants, newest first.
SELECT o.order_id, r.name AS italian_restaurant_name
FROM orders o JOIN restaurants r ON o.restaurant_id = r.restaurant_id
WHERE r.cuisine = 'Italian'
ORDER BY o.order_time DESC;

-- Show every reward transaction with the reward's name instead of its ID.
SELECT rt.order_id, r.name AS reward_name
FROM reward_transactions rt JOIN rewards r
ON rt.reward_id = r.reward_id;
-- reward_id is what both tables have in COMMON

-- How many menu items does each restaurant offer? Show the restaurant's name.
SELECT r.name, COUNT(*) AS num_menu_items
FROM menu_items m JOIN restaurants r
ON m.restaurant_id = r.restaurant_id
GROUP BY r.name;
 
-- How many orders has each driver delivered? Show the driver's name, busiest first.
SELECT d.name AS driver_name, COUNT(*) AS num_orders_delivered
FROM drivers d JOIN orders o
ON d.driver_id = o.driver_id
GROUP BY d.name
ORDER BY num_orders_delivered DESC;

-- Which reward has been used the most? Show its name.
SELECT r.name AS reward_name, COUNT(*) AS num_times_used
FROM rewards r JOIN reward_transactions rt
ON r.reward_id = rt.reward_id
GROUP BY r.name
ORDER BY num_times_used DESC;

-- Challenge: What is the average rating of reviews for each restaurant? Show the restaurant's name, rounded to 1 decimal place.
SELECT r.name as restaurant_name, ROUND(AVG(rv.rating), 1) AS average_rating
FROM reviews rv
JOIN orders o ON rv.order_id = o.order_id
JOIN restaurants r ON o.restaurant_id = r.restaurant_id
GROUP BY r.name;