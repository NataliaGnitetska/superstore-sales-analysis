# Superstore Sales & Profitability Analysis

PostgreSQL • SQL • Power BI • Data Cleaning • Data Analysis • Dashboard

## 📌 Project Overview

This project focuses on analyzing sales and profitability of the Superstore based on historical order data.

SQL (PostgreSQL) was used to prepare and analyze the data, while an interactive dashboard was created in Power BI to visualize the results.

The goal of the project is to investigate factors affecting business profitability, including the impact of discounts, the performance of product categories and regions, sales trends, and unprofitable products.

The analysis resulted in conclusions and business recommendations aimed at improving profitability.

## 📌 Dashboard

[superstore_dashboard.pbix](superstore_dashboard.pbix)

![Dashboard](screenshots/Dashboard.png)

## 📌 Project Structure

1. **Data Preparation** — importing, cleaning, and transforming data in PostgreSQL.
2. **Analytical Cases:**
   - Case 1. Analysis of the Impact of Discounts on Profit.
   - Case 2. Product Category Profitability Analysis.
   - Case 3. Regional Performance Analysis.
   - Case 4. Sales Trends Analysis.
   - Case 5. Unprofitable Products Analysis.
3. **Overall Conclusion** — summary of the analysis.
4. **Business Recommendations** — suggestions for improving profitability.

## 📌 Data Source

The project uses the [Superstore Sales](https://www.kaggle.com/datasets/ishanshrivastava28/superstore-sales) dataset from Kaggle.

## 📌 Data Import and Preparation

The data was imported from a CSV file into PostgreSQL using pgAdmin.

### Import Issues

- The file used `;` instead of `,` as the delimiter.
- The file encoding was WIN1251 instead of UTF-8.
- Dates were stored as text in the `DD.MM.YYYY` format.
- Numeric values used a comma instead of a period as the decimal separator (e.g., `261,96`).

### Data Loading

To avoid import errors, all columns were initially loaded into a staging table named `sales_raw` with the `TEXT` data type.

[00_create_raw_table.sql](SQL/00_create_raw_table.sql)

### Data Cleaning

The following SQL transformations were used to create the cleaned table `sales_clean`:

- `TO_DATE()` — converts text values into the date format.
- `REPLACE()` — replaces commas with periods in numeric values.
- `CAST()` — converts text values into the appropriate numeric data types.

[00_create_clean_table.sql](SQL/00_create_clean_table.sql)

### Result

After cleaning, the data was ready for further analysis and visualization.

## 📌 Case 1. Analysis of the Impact of Discounts on Profit

During the initial analysis, more than 1,800 sales with negative profit (`profit < 0`) were identified. This prompted further investigation into the possible impact of discounts on profitability.

### Hypothesis

High discounts may negatively affect sales profitability and lead to losses.

### Analysis Method

To test the hypothesis, average profit (`AVG(profit)`) was analyzed in relation to the discount level (`discount`).

[01_discount_analysis.sql](SQL/01_discount_analysis.sql)

### Results

| discount | orders_count | avg_profit |
|---:|---:|---:|
| 0% | 4,798 | 66.90 |
| 10% | 94 | 96.06 |
| 15% | 52 | 27.29 |
| 20% | 3,657 | 24.70 |
| 30% | 227 | -45.68 |
| 32% | 27 | -88.56 |
| 40% | 206 | -111.93 |
| 45% | 11 | -226.65 |
| 50% | 66 | -310.70 |
| 60% | 138 | -43.08 |
| 70% | 418 | -95.87 |
| 80% | 300 | -101.80 |

Key observations:

- At discount levels of up to 20%, average profit remained positive.
- Starting at approximately 30% discount, average profit became negative.
- The largest average losses were observed at discount levels of 40–50%.

### Conclusion

High discounts are associated with lower profitability and loss-making sales. This may indicate an overly aggressive discount policy or insufficient margins on certain products.

## 📌 Case 2. Product Category Profitability Analysis

### Problem

The analysis revealed that the Furniture category had high sales volume but significantly lower profitability compared to other categories.

### Hypothesis

High discounts in the Furniture category may negatively affect its profitability.

### Analysis Method

The following metrics were analyzed to evaluate category profitability:

- Total sales (`sales`);
- Total profit (`profit`);
- Profit margin (`profit margin`);
- Average discount (`avg discount`);
- Average profit (`avg profit`).

[02_category_profitability.sql](SQL/02_category_profitability.sql)

### Results

| Category | Profit Margin | Avg Discount | Avg Profit |
|---|---:|---:|---:|
| Furniture | 2.49% | 0.17 | 8.70 |
| Office Supplies | 17.04% | 0.16 | 20.33 |
| Technology | 17.40% | 0.13 | 78.75 |

### Conclusion

The Furniture category has the lowest profitability and the highest average discount level among all categories. This is consistent with the hypothesis that discounts may have a negative impact on the profitability of this category.

## 📌 Case 3. Regional Performance Analysis

### Problem

Regions may demonstrate different levels of sales performance and profitability. A comparative analysis of key regional metrics was conducted to evaluate business performance across regions.

### Analysis Method

The following metrics were calculated to assess regional performance:

- Total sales (`total_sales`);
- Total profit (`total_profit`);
- Total quantity sold (`total_quantity`);
- Profit margin (`profit margin`).

[03_regional_analysis.sql](SQL/03_regional_analysis.sql)

### Results

| Region | Total Sales | Total Profit | Quantity | Profit Margin |
|---|---:|---:|---:|---:|
| West | 725,457 | 108,418 | 12,266 | 14.94% |
| East | 678,781 | 91,522 | 10,618 | 13.48% |
| South | 391,721 | 46,749 | 6,209 | 11.93% |
| Central | 501,239 | 39,706 | 8,780 | 7.92% |

### Conclusion

- **West** — the strongest results in terms of sales volume, total profit, and profitability.
- **East** — ranks second in sales volume and profitability.
- **South** — has the lowest sales volume, but its profitability is higher than that of Central.
- **Central** — has the lowest profitability (7.92%) despite relatively high sales volume.

The low profitability of Central may indicate issues with profit margins or the discount policy in this region.

## 📌 Case 4. Sales Trends Analysis

### Problem

To evaluate business performance over time, sales and profit were analyzed across the study period.

### Analysis Method

The analysis covered:

- Monthly sales trends;
- Profit trends;
- Seasonal fluctuations;
- Periods with negative profit.

[04_monthly
