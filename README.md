# Data Analyst SQL Capstone Project

## Project Summary

This project analyzes customer financial activity using SQL to generate
business insights for a financial services platform.

The analysis focuses on identifying high-value customers, understanding
transaction behavior, detecting inactive accounts, and estimating
customer lifetime value (CLV).

The project demonstrates practical SQL skills including:

- Data aggregation
- Joins and subqueries
- Conditional logic
- Customer segmentation
- Business metric calculation

The analysis was performed using MySQL and executed in MySQL Workbench.

---
---

## Dataset Description

The database consists of four main tables:

### users_customuser
Contains customer demographic information including
customer ID, name, and account signup date.

### savings_savingsaccount
Contains records of deposit transactions performed by customers.

### plans_plan
Contains records of savings and investment plans created by customers.

### withdrawals_withdrawal
Contains records of withdrawal transactions from customer accounts.

---
---

## SQL Skills Demonstrated

This project demonstrates the following SQL techniques:

- Aggregate functions (SUM, COUNT, AVG, MAX)
- Joins across multiple tables
- Subqueries
- CASE statements for data categorization
- Date calculations using TIMESTAMPDIFF and DATEDIFF
- Customer segmentation analysis
- Business metric calculation (Customer Lifetime Value)

These techniques are commonly used in real-world data analysis
for financial and product analytics.

---
---

## Question 1: High-Value Customers with Multiple Products

## Approach
To identify high-value customers with both savings and investment plans, I used subqueries 
to aggregate data from the plans_plan and savings_savingsaccount tables.

First, I counted the number of savings plans per customer by filtering where 
`is_regular_savings = 1`.

Next, I counted investment plans using the condition `is_a_fund = 1`.

I also calculated total deposits per customer by summing the `confirmed_amount` field 
from the savings_savingsaccount table. Since all values are stored in kobo, I divided 
the total by 100 to convert them into naira.

These aggregated results were then joined with the users_customuser table using the 
`owner_id` foreign key. This ensured that only customers who have both savings and 
investment plans appear in the final result.

Finally, the results were sorted by total deposits in descending order to identify 
the highest-value customers.

---
---

## Question 2: Transaction Frequency Analysis

## Approach

The goal of this analysis was to determine how frequently customers perform 
transactions and classify them into usage segments.

First, I calculated the total number of transactions for each customer using 
the savings_savingsaccount table.

Next, I determined the number of months each customer has been active by 
calculating the difference between their earliest and most recent transaction 
dates using the TIMESTAMPDIFF function.

The average number of transactions per month was then calculated by dividing 
the total number of transactions by the number of active months.

After calculating transactions per month, customers were categorized using a 
CASE statement into three groups:

- High Frequency (10 or more transactions per month)
- Medium Frequency (3 to 9 transactions per month)
- Low Frequency (2 or fewer transactions per month)

Finally, the results were aggregated to count how many customers fall into 
each category and to calculate the average transactions per month for each 
segment.

This approach helps the business understand customer engagement levels and 
identify highly active users.

# Challenges

One challenge encountered during the project was resolving issues related to table joins 
and ensuring that duplicate rows did not inflate the results. This was addressed by 
performing aggregations in subqueries before joining the tables.

Another challenge involved understanding the structure of the dataset and identifying 
the correct columns to use for customer names and transaction values. Inspecting the 
table schema helped resolve this issue.

---
---

## Question 3: Account Inactivity Alert

## Approach

The objective of this task was to identify savings or investment plans that have 
not received any inflow transactions for more than one year (365 days).

To achieve this, I joined the plans_plan table with the savings_savingsaccount 
table using the plan_id foreign key.

I calculated the most recent transaction date for each plan using the MAX 
aggregation function on the created_on column.

Next, I computed the number of inactive days by calculating the difference 
between the current date and the last transaction date using the DATEDIFF 
function.

Plans were categorized as either "Savings" or "Investment" based on the 
is_regular_savings and is_a_fund flags.

Finally, I filtered the results to include only plans with inactivity greater 
than 365 days using the HAVING clause.

---
---

## Question 4: Customer Lifetime Value (CLV) Estimation

## Approach

The objective of this task was to estimate Customer Lifetime Value (CLV) using 
a simplified revenue model based on transaction activity and customer tenure.

First, I calculated the tenure of each customer in months using the 
TIMESTAMPDIFF function between the customer's signup date and the current date.

Next, I counted the total number of transactions performed by each customer 
using the savings_savingsaccount table.

The profit per transaction was assumed to be 0.1% of the transaction value. 
Since all transaction values are stored in kobo, I adjusted the calculation by 
dividing by 100 to convert the values to naira.

The Customer Lifetime Value was then estimated using the formula:

CLV = (total_transactions / tenure_months) × 12 × average_profit_per_transaction

Finally, the results were sorted in descending order to identify the most 
valuable customers.

---

## Dashboard

Below is a combined dashboard visualizing insights from all four analyses:

![Dashboard](visualizations/full_dashboard.png)


# Tools Used

- MySQL
- MySQL Workbench
- GitHub

---

# Author

David Abukar
