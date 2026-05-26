
-- Monthly_sales_trends
SELECT
    DATE_TRUNC('month', order_date) AS month,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM sales_clean
GROUP BY DATE_TRUNC('month', order_date)
ORDER BY month;