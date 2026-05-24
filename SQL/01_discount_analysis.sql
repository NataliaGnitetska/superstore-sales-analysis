SELECT 
    discount,
    COUNT(*) AS orders_count,
    ROUND(AVG(profit), 2) AS avg_profit
FROM sales_clean
GROUP BY discount
ORDER BY discount;
