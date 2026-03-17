-- Project_Q1.sql
-- High-Value Customers with Multiple Products
-- Identify customers who have at least one funded savings plan
-- and one funded investment plan, sorted by total deposits.

USE data_analytics_project;

SELECT
    u.id AS owner_id,
    COALESCE(CONCAT(u.first_name, ' ', u.last_name), u.username) AS name,
    sp.savings_count,
    ip.investment_count,
    td.total_deposits
FROM users_customuser u

-- Count savings plans per customer
JOIN (
    SELECT owner_id, COUNT(*) AS savings_count
    FROM plans_plan
    WHERE is_regular_savings = 1
    GROUP BY owner_id
) sp
ON u.id = sp.owner_id

-- Count investment plans per customer
JOIN (
    SELECT owner_id, COUNT(*) AS investment_count
    FROM plans_plan
    WHERE is_a_fund = 1
    GROUP BY owner_id
) ip
ON u.id = ip.owner_id

-- Calculate total deposits per customer
JOIN (
    SELECT owner_id, SUM(confirmed_amount)/100 AS total_deposits
    FROM savings_savingsaccount
    GROUP BY owner_id
) td
ON u.id = td.owner_id

-- Sort customers by highest deposits
ORDER BY td.total_deposits DESC;