USE data_analytics_project;

SELECT
    p.id AS plan_id,
    p.owner_id,

    CASE
        WHEN p.is_regular_savings = 1 THEN 'Savings'
        WHEN p.is_a_fund = 1 THEN 'Investment'
    END AS type,

    MAX(s.created_on) AS last_transaction_date,

    DATEDIFF(CURDATE(), MAX(s.created_on)) AS inactivity_days

FROM plans_plan p

JOIN savings_savingsaccount s
ON p.id = s.plan_id

GROUP BY
    p.id,
    p.owner_id,
    p.is_regular_savings,
    p.is_a_fund

HAVING inactivity_days > 365;