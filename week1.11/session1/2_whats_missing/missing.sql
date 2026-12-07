
-- Email 1
-- Which menu items have never been ordered, even once? 
-- Please include the restaurant_id so I know who to tell
SELECT m.restaurant_id, m.name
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

-- Email 4
-- How many orders has each restaurant had? 
-- Please include restaurants with no orders at all, showing 0, and put the busiest first

-- Email 5
-- Can you show me every restaurant with its number of menu items, smallest first? 
-- A restaurant with no items should show 0

-- Email 6 
-- Please list every customer next to the name of the customer who referred them
-- Customers nobody referred should still be on the list, with an empty space
-- *Hint: you'll need the `customers` table twice, with two aliases.*

-- Email 7
-- How many **delivered** orders has each driver completed? 
-- Every driver must appear, including drivers with none, and put the lowest first

-- Email 8
-- Which restaurants have no reviews at all? 
-- That includes restaurants with no orders

-- Email 9
-- Which gold-tier customers have never used a single reward? 
-- I'd like their names so we can remind them about their benefits