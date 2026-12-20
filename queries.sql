-- Query 1: Churn rate by contract type
SELECT Contract,
       COUNT(*) AS customers,
       ROUND(AVG(ChurnFlag) * 100, 1) AS churn_percent
FROM customers
GROUP BY Contract
ORDER BY churn_percent DESC;

-- Query 2: Churn rate by tenure group
SELECT TenureGroup,
       COUNT(*) AS customers,
       ROUND(AVG(ChurnFlag) * 100, 1) AS churn_percent
FROM customers
GROUP BY TenureGroup
ORDER BY churn_percent DESC;

-- Query 3: Monthly revenue lost by contract
SELECT Contract,
       ROUND(SUM(MonthlyRevenueLost), 2) AS monthly_lost
FROM customers
GROUP BY Contract
ORDER BY monthly_lost DESC;