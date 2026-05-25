
-- Regional_analysis
SELECT
	region,
	SUM(sales) AS total_sales, 
	SUM(profit) AS total_profit, 
	SUM(quantity) AS total_quantity
FROM sales_clean
GROUP BY region;

SELECT
    region,
    ROUND(SUM(profit) * 100.0 / SUM(sales), 2) AS profit_margin
FROM sales_clean
GROUP BY region
ORDER BY profit_margin DESC;