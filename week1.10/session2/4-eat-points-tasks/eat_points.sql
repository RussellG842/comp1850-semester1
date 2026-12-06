1. List the rewards that cost 300 points or fewer, cheapest first.
SELECT name, points_cost
FROM rewards
WHERE points_cost <= 300
ORDER BY points_cost ASC;

2. How many loyalty accounts were created in November 2026?
SELECT COUNT(*) AS accounts_created_in_november
FROM loyalty_accounts
WHERE date_created >= '2026-11-01'
AND date_created < '2026-12-01';

3. Leeds Eats is adding a new reward: *Free garlic bread*, costing 150 points, for bronze members and above. Add it.
INSERT INTO rewards (name, points_cost, tier_required)
VALUES ('Free garlic bread', 150, 'bronze');

4. The customer with loyalty account 5 has moved up to silver. Update their account. Run a `SELECT` before and after to check it worked.
SELECT account_id, tier
FROM loyalty_accounts
WHERE account_id = 5;

UPDATE loyalty_accounts
SET tier = 'silver'
WHERE account_id = 5;

SELECT account_id, tier
FROM loyalty_accounts
WHERE account_id = 5;

5. Try to set loyalty account 6's tier to `'platinum'`. What happens, and which part of the table design causes it?
UPDATE loyalty_accounts
SET tier = 'platinum'
WHERE account_id = 6;

6. What is the total number of points spent across all reward transactions? And the average points per transaction, to 1 decimal place?
SELECT SUM(points_cost) AS total_points_spent, ROUND(AVG(points_cost), 1) AS average_points_per_transaction
FROM reward_transactions;

7. Which tiers have more than 10 accounts? Show only those tiers.
SELECT tier, COUNT(*) AS account_count
FROM loyalty_accounts
GROUP BY tier
HAVING COUNT(*) > 10;
,
8. Show the names of all customers with a gold account.
SELECT c.name AS customers_with_gold_account
FROM customers c
JOIN loyalty_accounts l ON c.customer_id = l.customer_id
WHERE l.tier = 'gold';

9. For each reward, show its name, how many times it has been used, and the total points spent on it. Most popular first.
SELECT r.name, COUNT(*) AS times_used, SUM(rt.points_cost) AS total_points_spent
FROM rewards r
JOIN reward_transactions rt ON r.reward_id = rt.reward_id
GROUP BY r.reward_id, r.name
ORDER BY times_used DESC;

10. Show every reward transaction with the reward's name and the time of the order it was used on.
SELECT rt.order_id, r.name AS reward_name, o.order_time
FROM reward_transactions rt
JOIN rewards r ON rt.reward_id = r.reward_id
JOIN orders o ON rt.order_id = o.order_id;
