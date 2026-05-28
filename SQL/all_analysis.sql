SELECT *
FROM sales_clean;

-- Count of unprofitable orders

SELECT 
    COUNT(*) AS negative_profit_orders
FROM sales_clean
WHERE profit < 0;
-- 1871

-- Total negative profit

SELECT 
    ROUND(SUM(profit), 2) AS total_negative_profit
FROM sales_clean
WHERE profit < 0;
-- -156131.29

-- Total positive profit

SELECT 
    ROUND(SUM(profit), 2) AS total_positive_profit
FROM sales_clean
WHERE profit > 0;
-- 442528.31

-- Analysis of the impact of discounts on profit

SELECT 
    discount,
    COUNT(*) AS orders_count,
    ROUND(AVG(profit), 2) AS avg_profit
FROM sales_clean
GROUP BY discount
ORDER BY discount;


-- Percentage of unprofitable orders

SELECT 
    ROUND(
        COUNT(CASE WHEN profit < 0 THEN 1 END) * 100.0 / COUNT(*),
        2
    ) AS negative_profit_percentage
FROM sales_clean;
-- 18.72

-- Category_profitability
SELECT 
    category,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit,
    ROUND(SUM(profit) * 100.0 / SUM(sales), 2) AS profit_margin
FROM sales_clean
GROUP BY category
ORDER BY profit_margin;

SELECT 
    category,
    ROUND(AVG(discount), 2) AS avg_discount,
    ROUND(AVG(profit), 2) AS avg_profit
FROM sales_clean
GROUP BY category;

-- Regional_analysis
SELECT
	region,
	SUM(sales) AS total_sales, 
	SUM(profit) AS total_profit, 
	SUM(quantity) AS total_quantity,
    ROUND(SUM(profit) * 100.0 / SUM(sales), 2) AS profit_margin
FROM sales_clean
GROUP BY region
ORDER BY profit_margin DESC;

-- Monthly_sales_trends
SELECT
    DATE_TRUNC('month', order_date) AS month,
    ROUND(SUM(sales), 2) AS total_sales,
    ROUND(SUM(profit), 2) AS total_profit
FROM sales_clean
GROUP BY DATE_TRUNC('month', order_date)
ORDER BY month;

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
ORDER BY unprofitable_products DESC;