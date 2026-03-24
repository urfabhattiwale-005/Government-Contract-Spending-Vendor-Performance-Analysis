CREATE DATABASE fpds_inventory;
USE fpds_inventory;

SELECT * FROM begin_inventory;

-- Vendor Contribution to Total Spending
SELECT 
    Brand,
    SUM(total_spending) AS total_spending,
    ROUND(
        SUM(total_spending) * 100 / 
        (SELECT SUM(total_spending) FROM contracts),
        2
    ) AS contribution_percent
FROM contracts
GROUP BY Brand
ORDER BY contribution_percent DESC;

-- Vendor Contribution to Total Spending
SELECT 
    Brand,
    SUM(total_spending) AS total_spending,
    ROUND(
        SUM(total_spending) * 100 / 
        (SELECT SUM(total_spending) FROM contracts),
        2
    ) AS contribution_percent
FROM contracts
GROUP BY Brand
ORDER BY contribution_percent DESC;

-- Vendor Ranking (Performance Hierarchy)
SELECT 
    Brand,
    SUM(total_spending) AS total_spending,
    RANK() OVER (ORDER BY SUM(total_spending) DESC) AS rank_position
FROM contracts
GROUP BY Brand;

-- Monthly Spending Trend + Growth
SELECT 
    month,
    SUM(total_spending) AS total_spending,
    LAG(SUM(total_spending)) OVER (ORDER BY month) AS prev_month,
    ROUND(
        (SUM(total_spending) - LAG(SUM(total_spending)) OVER (ORDER BY month)) 
        / LAG(SUM(total_spending)) OVER (ORDER BY month) * 100,
        2
    ) AS growth_percent
FROM contracts
GROUP BY month
ORDER BY month;


-- High-Value Transaction Detection (Outliers)
SELECT *
FROM contracts
WHERE total_spending >
(
    SELECT AVG(total_spending) + 2 * STDDEV(total_spending)
    FROM contracts
);

--  Year-wise Spending Analysis
SELECT 
    year,
    SUM(total_spending) AS total_spending,
    COUNT(*) AS transactions
FROM contracts
GROUP BY year
ORDER BY year;

-- Vendor Diversification (Product Variety)
SELECT 
    Brand,
    COUNT(DISTINCT Description) AS product_variety
FROM contracts
GROUP BY Brand
ORDER BY product_variety DESC;