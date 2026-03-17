USE data_analytics_project;
SELECT
    owner_id,
    COUNT(*) AS total_transactions
FROM savings_savingsaccount
GROUP BY owner_id;
SELECT
    owner_id,
    COUNT(*) AS total_transactions,
    TIMESTAMPDIFF(
        MONTH,
        MIN(created_on),
        MAX(created_on)
    ) + 1 AS active_months
FROM savings_savingsaccount
GROUP BY owner_id;
SELECT
    owner_id,
    COUNT(*) AS total_transactions,
    TIMESTAMPDIFF(
        MONTH,
        MIN(created_on),
        MAX(created_on)
    ) + 1 AS active_months,
    COUNT(*) /
    (TIMESTAMPDIFF(
        MONTH,
        MIN(created_on),
        MAX(created_on)
    ) + 1) AS transactions_per_month
FROM savings_savingsaccount
GROUP BY owner_id;
SELECT
    owner_id,
    COUNT(*) /
    (TIMESTAMPDIFF(MONTH, MIN(created_on), MAX(created_on)) + 1)
    AS transactions_per_month,

    CASE
        WHEN COUNT(*) /
             (TIMESTAMPDIFF(MONTH, MIN(created_on), MAX(created_on)) + 1) >= 10
        THEN 'High Frequency'

        WHEN COUNT(*) /
             (TIMESTAMPDIFF(MONTH, MIN(created_on), MAX(created_on)) + 1)
             BETWEEN 3 AND 9
        THEN 'Medium Frequency'

        ELSE 'Low Frequency'
    END AS frequency_category

FROM savings_savingsaccount
GROUP BY owner_id;
USE data_analytics_project;

SELECT
    frequency_category,
    COUNT(*) AS customer_count,
    AVG(transactions_per_month) AS avg_transactions_per_month
FROM
(
    SELECT
        owner_id,

        COUNT(*) /
        (TIMESTAMPDIFF(MONTH, MIN(created_on), MAX(created_on)) + 1)
        AS transactions_per_month,

        CASE
            WHEN COUNT(*) /
                 (TIMESTAMPDIFF(MONTH, MIN(created_on), MAX(created_on)) + 1) >= 10
            THEN 'High Frequency'

            WHEN COUNT(*) /
                 (TIMESTAMPDIFF(MONTH, MIN(created_on), MAX(created_on)) + 1)
                 BETWEEN 3 AND 9
            THEN 'Medium Frequency'

            ELSE 'Low Frequency'
        END AS frequency_category

    FROM savings_savingsaccount
    GROUP BY owner_id

) customer_stats

GROUP BY frequency_category;