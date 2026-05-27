
-- Unprofitable_products
SELECT 
    product_id,
    ROUND(SUM(sales), 2) AS total_sales,
    SUM(quantity) AS total_quantity,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(AVG(discount), 2) AS avg_discount
FROM sales_clean
GROUP BY product_id
HAVING SUM(profit) < 0
ORDER BY total_profit ASC;

SELECT
    category,
    COUNT(*) AS unprofitable_products
FROM (
    SELECT
        product_id,
        category,
        SUM(profit) AS total_profit
    FROM sales_clean
    GROUP BY product_id, category
    HAVING SUM(profit) < 0
) t
GROUP BY category