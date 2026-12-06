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

4. The customer with loyalty account 5 has moved up to silver. Update their account. Run a `SELECT` before and after to check it worked.

5. Try to set loyalty account 6's tier to `'platinum'`. What happens, and which part of the table design causes it?

6. What is the total number of points spent across all reward transactions? And the average points per transaction, to 1 decimal place?
SELECT SUM(points_spent) AS total_points_spent, ROUND(AVG(points_spent), 1) AS average_points_per_transaction
FROM reward_transactions;

7. Which tiers have more than 10 accounts? Show only those tiers.

8. Show the names of all customers with a gold account.

9. For each reward, show its name, how many times it has been used, and the total points spent on it. Most popular first.

10. Show every reward transaction with the reward's name and the time of the order it was used on.