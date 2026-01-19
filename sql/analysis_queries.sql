-- Total revenue
SELECT SUM(Amount) AS total_revenue
FROM transactions;

-- Number of unique customers
SELECT COUNT(DISTINCT CustomerID) AS total_customers
FROM transactions;

-- Revenue by category
SELECT Category, SUM(Amount) AS revenue
FROM transactions
GROUP BY Category
ORDER BY revenue DESC;

-- Top 5 customers by spending
SELECT CustomerID, SUM(Amount) AS total_spent
FROM transactions
GROUP BY CustomerID
ORDER BY total_spent DESC
LIMIT 5;

-- Monthly revenue trend
SELECT strftime('%Y-%m', Date) AS month, SUM(Amount) AS revenue
FROM transactions
GROUP BY month
ORDER BY month;
