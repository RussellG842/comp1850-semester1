
-- Email 1
-- Which menu items have never been ordered, even once? 
-- Please include the restaurant_id so I know who to tell
SELECT m.restaurant_id, m.name AS menu_item
    FROM menu_items m 
    LEFT JOIN order_items oi
    ON m.item_id = oi.item_id
    WHERE oi.order_id IS NULL;

-- Email 2
-- Which orders don't have a review yet?
-- The order ID and customer ID are enough
SELECT o.order_id, o.customer_id
    FROM orders o
    LEFT JOIN reviews r
    ON o.order_id = r.order_id
    WHERE r.order_id is NULL;

-- Email 3 
-- Which customers haven't opened an Eat Points account?
-- I'd like there names and email addresses so we can invite them
SELECT c.name AS customer_name, c.email AS email_address
    FROM customers c
    LEFT JOIN loyalty_accounts la
    ON c.customer_id = la.customer_id
    WHERE la.customer_id IS NULL;

-- Email 4 - COUNT IT
-- How many orders has each restaurant had? 
-- Please include restaurants with no orders at all, showing 0, and put the busiest first
SELECT r.name AS restaurant_name,
    COUNT(o.order_id) AS total_orders
    FROM restaurants r
    LEFT JOIN orders o
    ON r.restaurant_id = o.restaurant_id
    GROUP BY r.name
    ORDER BY total_orders DESC;

-- Email 5 - COUNT IT
-- Can you show me every restaurant with its number of menu items, smallest first? 
-- A restaurant with no items should show 0
SELECT r.name AS restaurant_name,
    COUNT(mi.item_id) AS number_of_menu_items
    FROM restaurants r
    LEFT JOIN menu_items mi
    ON r.restaurant_id = mi.restaurant_id
    GROUP BY r.name
    ORDER BY number_of_menu_items ASC;

-- Email 6 
-- Please list every customer next to the name of the customer who referred them
-- Customers nobody referred should still be on the list, with an empty space
-- *Hint: you'll need the `customers` table twice, with two aliases.*
SELECT c.name AS customer_name, 
    c.referred_by AS referring_customer_id,
    cs.name AS referring_customer_name
    FROM customers c
    LEFT JOIN customers cs
    ON c.referred_by = cs.customer_id;

-- Email 7 - COUNT IT
-- How many **delivered** orders has each driver completed? 
-- Every driver must appear, including drivers with none, and put the lowest first
-- AND goes before GROUP BY + ORDER BY
SELECT d.name AS driver_name, 
    COUNT(o.order_id) AS total_delivered_orders
    FROM drivers d
    LEFT JOIN orders o
    ON d.driver_id = o.driver_id
    AND o.status = 'delivered'
    GROUP BY d.name 
    ORDER BY total_delivered_orders ASC;

-- Email 8 - COUNT IT
-- Which restaurants have no reviews at all? 
-- That includes restaurants with no orders
SELECT r.name AS restaurant_name,
    COUNT(rv.review_id) AS total_reviews
    FROM restaurants r
    LEFT JOIN orders o
        ON r.restaurant_id = o.restaurant_id
    LEFT JOIN reviews rv
        ON o.order_id = rv.order_id
    GROUP BY r.restaurant_id, r.name
    HAVING COUNT(rv.review_id) = 0;

-- Shows FULL LIST of restaurants with their review count
SELECT r.name AS restaurant_name,
    COUNT(rv.review_id) AS total_reviews
    FROM restaurants r
    LEFT JOIN orders o
        ON r.restaurant_id = o.restaurant_id
    LEFT JOIN reviews rv
        ON o.order_id = rv.order_id
    GROUP BY r.restaurant_id, r.name
    ORDER BY total_reviews ASC;

-- Email 9 - COUNT IT
-- Which gold-tier customers have never used a single reward? 
-- I'd like their names so we can remind them about their benefits
SELECT c.name AS gold_tier_customer,
    COUNT(rt.reward_id) AS rewards_used
    FROM customers c
    JOIN loyalty_accounts la
        ON c.customer_id = la.customer_id
    LEFT JOIN orders o
        ON c.customer_id = o.customer_id
    LEFT JOIN reward_transactions rt
        ON o.order_id = rt.order_id
    WHERE la.tier = 'gold'
    GROUP BY c.customer_id, c.name
    ORDER BY rewards_used ASC;
