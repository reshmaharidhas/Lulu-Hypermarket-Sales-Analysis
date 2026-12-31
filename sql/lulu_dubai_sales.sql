# BUSINESS PROBLEM: How did net sales decline in the Festival City store in 2024?

# Load the table
SELECT * FROM lulu_hypermarket_dubai_sales_2022_2026;

# Create a staging table
CREATE TABLE lulu_dubai_sales AS SELECT * FROM lulu_hypermarket_dubai_sales_2022_2026;

# Display the rows in the staging table.
SELECT * FROM lulu_dubai_sales;

-- INITIAL DATA EXPLORATION
-- Total rows
SELECT COUNT(*) FROM lulu_dubai_sales;
/* 
21154 rows
*/

-- Datatype checking
SHOW COLUMNS FROM lulu_dubai_sales;
/*
Transaction_ID	text	YES
Date	text	YES
Year	int	YES
Month	int	YES
Quarter	text	YES
Store_Branch	text	YES
Category	text	YES
Sub_Category	text	YES
SKU	text	YES
Product_Name	text	YES
Unit_Price_AED	double	YES
Quantity	int	YES
Discount_Pct	int	YES
Revenue_AED	double	YES
Cost_AED	double	YES
Profit_AED	double	YES
Payment_Method	text	YES
Sales_Channel	text	YES
Customer_Segment	text	YES
*/

-- Checking for NULL values.
SELECT * FROM lulu_dubai_sales 
WHERE Transaction_ID IS NULL OR 
`Date` IS NULL OR 
`Year` IS NULL OR 
`Month` IS NULL OR 
`Quarter` IS NULL OR 
Store_Branch IS NULL OR 
Category IS NULL OR 
Sub_Category IS NULL OR 
SKU IS NULL OR 
Product_Name IS NULL OR 
Unit_Price_AED IS NULL OR 
Quantity IS NULL OR 
Discount_Pct IS NULL OR 
Revenue_AED IS NULL;

SELECT * FROM lulu_dubai_sales 
WHERE Cost_AED IS NULL OR 
Profit_AED IS NULL OR 
Payment_Method IS NULL OR 
Sales_Channel IS NULL OR 
Customer_Segment IS NULL;
-- Observation: No null data

-- Duplicate rows check
SELECT Transaction_ID,COUNT(*) FROM lulu_dubai_sales GROUP BY Transaction_ID HAVING COUNT(*)>1; -- No duplicate transactions.

-- Checking inconsistencies in the data
SELECT Year,COUNT(*) FROM lulu_dubai_sales GROUP BY Year; 
/*
2022	4784
2023	4701
2024	4260
2025	3917
2026	3492
*/

SELECT Date,COUNT(*) FROM lulu_dubai_sales GROUP BY Date;
/*
01-01-2022	12
02-01-2022	11
03-01-2022	7
04-01-2022	21
05-01-2022	14
06-01-2022	15  and more rows
*/

SELECT DISTINCT Month FROM lulu_dubai_sales;  -- 1 to 12

SELECT Quarter,COUNT(*) FROM lulu_dubai_sales GROUP BY Quarter;
/*
Q1	5645
Q2	5073
Q3	4801
Q4	5635
*/

SELECT DISTINCT Store_Branch FROM lulu_dubai_sales;
/*
Silicon Central
Karama
Al Barsha
Al Nahda
Al Qusais
Festival City
*/

SELECT Category,COUNT(*) FROM lulu_dubai_sales GROUP BY Category;
/*
Groceries & Fresh foods	12280
Electronics	4025
Home & living	4849
*/

SELECT Sub_Category,COUNT(*) FROM lulu_dubai_sales GROUP BY Sub_Category;
/*
Pantry Staples	3281
Beverages	2421
Dairy & Bakery	3365
Home Appliances	994
Smartphones	980
Home Decor	1233
Kitchenware	1188
Fresh Produce	3213
Laptops & Tablets	1027
Accessories	1024
Storage & Furniture	1217
Bedding & Bath	1211 */

SELECT SKU,COUNT(*) FROM lulu_dubai_sales GROUP BY SKU;
/*
GFF-PS-03	839
GFF-PS-04	798
GFF-BV-01	780
GFF-DB-01	822
GFF-DB-04	847
GFF-PS-02	798
GFF-DB-02	891
ELC-HA-02	321
ELC-SP-03	308
HML-HD-02	449
HML-KW-03	369
GFF-DB-03	805
GFF-FP-04	785
GFF-FP-03	788
ELC-LT-03	338
ELC-AC-03	362
ELC-HA-01	339
HML-HD-01	382
GFF-PS-01	846
GFF-FP-01	816
GFF-BV-02	863
ELC-SP-02	327
HML-SF-03	408
GFF-FP-02	824
GFF-BV-03	778
ELC-AC-02	325
ELC-HA-03	334
ELC-SP-01	345
HML-SF-02	411
HML-SF-01	398
HML-KW-01	397
HML-BB-02	379
ELC-AC-01	337
ELC-LT-02	354
HML-BB-01	406
HML-BB-03	426
HML-KW-02	422
HML-HD-03	402
ELC-LT-01	335
*/

SELECT Product_Name,COUNT(*) FROM lulu_dubai_sales GROUP BY Product_Name;
/*
Sunflower Cooking Oil (1.5L)	839
Whole Wheat Pasta (500g)	798
Mineral Water (12x1.5L)	780
Fresh Whole Milk (2L)	822
Cheddar Cheese Block (400g)	847
Extra Virgin Olive Oil (1L)	798
Arabic Flatbread (Pack)	891
Digital Air Fryer 5L	321
Budget Smartphone 64GB	308
Ceramic Table Lamp	449
Glass Food Storage Set (5-Pc)	369
Greek Yogurt (500g)	805
Fresh Strawberries (250g)	785
Cavendish Bananas (1kg)	788
15.6" Gaming Laptop RTX"	338
USB-C 65W Fast Charger	362
55" 4K Smart LED TV"	339
Modern Area Rug (160x230cm)	382
Basmati Rice (5kg)	846
Organic Avocados (500g)	816
Fresh Orange Juice (1L)	863
Flagship Smartphone 256GB	327
Stackable Wardrobe Organizer	408
Local Tomatoes (1kg)	824
Arabic Coffee Blend (250g)	778
Fast Power Bank 20000mAh	325
Front Load Washing Machine 8kg	334
Mid-Range 5G Smartphone 128GB	345
Foldable Study Desk	411
3-Tier Modular Storage Rack	398
Non-Stick Cookware Set (7-Pc)	397
Memory Foam Pillow (Pair)	379
Wireless Noise-Canceling Earbuds	337
10.9" Wi-Fi Tablet 64GB"	354
Egyptian Cotton Bedsheet King	406
Luxury Bath Towel Set (4-Pc)	426
Stainless Steel Cutlery Set (24-Pc)	422
Decorative Wall Mirror	402
14" Everyday Laptop i5"	335
*/

SELECT Payment_Method,COUNT(*) FROM lulu_dubai_sales GROUP BY Payment_Method;
/*
Card	11399
Lulu Happiness Points	1772
Digital Wallet	4179
Cash	3804
*/

SELECT Sales_Channel,COUNT(*) FROM lulu_dubai_sales GROUP BY Sales_Channel;
/*
Online / Delivery	4076
In-Store	17078
*/

SELECT Customer_Segment,COUNT(*) FROM lulu_dubai_sales GROUP BY Customer_Segment;
/*
Lulu Happiness Member	8512
Wholesale / Bulk	1683
Regular	10959
*/

SELECT MIN(Unit_Price_AED), MAX(Unit_Price_AED) FROM lulu_dubai_sales;
/*
4.37	4426.42
*/

SELECT MIN(Quantity), MAX(Quantity) FROM lulu_dubai_sales;
/*
Minimum quantity is 1
Maximum quantity is 6
*/

SELECT MIN(Discount_Pct),MAX(Discount_Pct) FROM lulu_dubai_sales;
/*
Minimum is 0
Maximum is 25
*/

SELECT MIN(Revenue_AED),MAX(Revenue_AED) FROM lulu_dubai_sales;
/*
Minimum is 3.93
Maximum is 8443.68
*/

SELECT MIN(Cost_AED),MAX(Cost_AED) FROM lulu_dubai_sales;
/*
Minimum is 3.15
Maximum is 7473.38
*/

SELECT MIN(Profit_AED),MAX(Profit_AED) FROM lulu_dubai_sales;
/*
Minimum is -1564.32 
Maximum is 1287.56
*/
SELECT * FROM lulu_dubai_sales WHERE Profit_AED<0;
SELECT Transaction_ID,Revenue_AED,Cost_AED,Profit_AED,ROUND((Revenue_AED-Cost_AED),2) AS profit FROM lulu_dubai_sales WHERE Profit_AED<0;
-- Observations: No inconsistent data in all column data.

SELECT * FROM lulu_dubai_sales WHERE `Date` LIKE '01-01-2022' AND Store_Branch LIKE 'Karama';
-- DATA CLEANING
-- Renaming column names
ALTER TABLE lulu_dubai_sales 
RENAME COLUMN Transaction_ID TO transaction_id,
RENAME COLUMN `Month` TO month_sales,
RENAME COLUMN `Year` TO year_sales,
RENAME COLUMN `Date` TO date_sales,
RENAME COLUMN `Quarter` TO quarter_sales,
RENAME COLUMN Store_Branch TO store_branch,
RENAME COLUMN Category TO category,
RENAME COLUMN Sub_Category TO sub_category,
RENAME COLUMN SKU TO sku,
RENAME COLUMN Product_Name TO product_name,
RENAME COLUMN Unit_Price_AED TO price_per_unit_aed,
RENAME COLUMN Quantity TO quantity,
RENAME COLUMN Discount_Pct TO discount_pct,
RENAME COLUMN Revenue_AED TO revenue_aed,
RENAME COLUMN Cost_AED TO cogs_aed,
RENAME COLUMN Profit_AED TO profit_aed,
RENAME COLUMN Payment_Method TO payment_method,
RENAME COLUMN Sales_Channel TO sales_channel,
RENAME COLUMN Customer_Segment TO customer_segment;

-- Checking irregularities in data
SELECT sku,COUNT(*) FROM lulu_dubai_sales WHERE product_name LIKE 'Fresh Whole Milk (2L)' GROUP BY sku;
/*
GFF-DB-01	822
*/

SELECT month_sales,COUNT(*) FROM lulu_dubai_sales WHERE quarter_sales LIKE 'Q1' GROUP BY month_sales;
/*
1	1989
2	1773
3	1883
*/
SELECT month_sales,COUNT(*) FROM lulu_dubai_sales WHERE quarter_sales LIKE 'Q2' GROUP BY month_sales;
/*
4	1858
5	1668
6	1547
*/
SELECT month_sales,COUNT(*) FROM lulu_dubai_sales WHERE quarter_sales LIKE 'Q3' GROUP BY month_sales;
/*
7	1443
8	1566
9	1792
*/
SELECT month_sales,COUNT(*) FROM lulu_dubai_sales WHERE quarter_sales LIKE 'Q4' GROUP BY month_sales;
/*
10	1790
11	1838
12	2007
*/
-- Checking if the profit is correctly calculated.
WITH ProfitCheckCTE AS (
	SELECT transaction_id,revenue_aed,cogs_aed,profit_aed,ROUND((revenue_aed-cogs_aed),2) AS profit FROM lulu_dubai_sales
)
SELECT * FROM ProfitCheckCTE WHERE profit_aed<>profit;  -- 0 rows returned. All rows have correct profit.

-- Checking if the discount is applied correctly 
WITH DiscountAmountCTE AS (
	SELECT 
    price_per_unit_aed,quantity,
    (price_per_unit_aed*quantity) AS gross_sales_aed,discount_pct,
    ROUND(((discount_pct*(price_per_unit_aed*quantity))/100),2) AS discount_amount_applied,
    revenue_aed 
    FROM lulu_dubai_sales 
    WHERE discount_pct!=0
),
NetSalesCTE AS (
	SELECT *,
    ROUND((gross_sales_aed-discount_amount_applied),2) AS net_sales_aed 
    FROM DiscountAmountCTE
)
SELECT *,ABS(revenue_aed-net_sales_aed) 
FROM NetSalesCTE 
WHERE 
revenue_aed<>net_sales_aed 
AND 
ROUND(ABS(revenue_aed-net_sales_aed),2)>0.01; -- No rows with incorrect discount applied.

-- Changing Datatype
UPDATE lulu_dubai_sales SET date_sales=str_to_date(date_sales,"%d-%m-%Y");
SELECT date_sales,EXTRACT(DAY FROM date_sales) AS day_num_sales FROM lulu_dubai_sales;

-- FEATURE ENGINEERING
-- Create a new column 'profit_status' based on profit_aed
ALTER TABLE lulu_dubai_sales ADD COLUMN profit_status VARCHAR(20);
UPDATE lulu_dubai_sales SET profit_status=CASE WHEN profit_aed>0 THEN "Profit" ELSE "Loss" END;
SELECT profit_status,COUNT(*) FROM lulu_dubai_sales GROUP BY profit_status;
/*
Profit	20487
Loss	667
*/
SELECT * FROM lulu_dubai_sales WHERE profit_status LIKE 'Loss';

-- revenue_before_discount (or) Gross sales
ALTER TABLE lulu_dubai_sales ADD COLUMN gross_sales_aed FLOAT;
UPDATE lulu_dubai_sales SET gross_sales_aed=(price_per_unit_aed*quantity);
SELECT MIN(gross_sales_aed),MAX(gross_sales_aed),ROUND(AVG(gross_sales_aed),2) AS average_gross_sales_aed FROM lulu_dubai_sales;
/*
Minimum gross sales is 4.37
Maximum gross sales is 8793.46
Average gross sales is 383.96
*/

-- discount_amount_aed
ALTER TABLE lulu_dubai_sales ADD COLUMN discount_amount_aed FLOAT;
UPDATE lulu_dubai_sales SET discount_amount_aed=ROUND(((discount_pct*gross_sales_aed)/100),2);

-- day_of_week
ALTER TABLE lulu_dubai_sales ADD COLUMN day_of_week VARCHAR(15);
UPDATE lulu_dubai_sales SET day_of_week=DAYNAME(date_sales);
SELECT day_of_week,COUNT(*) FROM lulu_dubai_sales GROUP BY day_of_week;
/*
Saturday	3082
Sunday	2935
Monday	3053
Tuesday	3006
Wednesday	3026
Thursday	3003
Friday	3049
*/

-- is_weekend
ALTER TABLE lulu_dubai_sales ADD COLUMN is_weekend INT;
UPDATE lulu_dubai_sales SET is_weekend=CASE WHEN (day_of_week LIKE 'Saturday' OR day_of_week LIKE 'Sunday') THEN 1 ELSE 0 END;
SELECT is_weekend,COUNT(*) FROM lulu_dubai_sales GROUP BY is_weekend;
/*
1	6017
0	15137
*/

-- order_size based on quantity (single,medium,bulk)
ALTER TABLE lulu_dubai_sales ADD COLUMN order_size VARCHAR(10);
UPDATE lulu_dubai_sales 
SET order_size=
	CASE 
		WHEN quantity=1 THEN 'Single' 
        WHEN quantity>=2 AND quantity<=4 THEN 'Medium' 
        ELSE 'Bulk' 
	END;
SELECT order_size,COUNT(*) FROM lulu_dubai_sales GROUP BY order_size;
/*
Single	9466
Medium	10084
Bulk	1604
*/

-- Has discount or not
ALTER TABLE lulu_dubai_sales ADD COLUMN has_discount INT;
UPDATE lulu_dubai_sales 
SET has_discount=
CASE 
	WHEN discount_pct=0 THEN 0 
    ELSE 1 
END;
-- Total orders by discount
SELECT has_discount,COUNT(*) FROM lulu_dubai_sales GROUP BY has_discount;
/*
0	12486
1	8668
*/

-- Reposition columns
ALTER TABLE lulu_dubai_sales MODIFY COLUMN day_of_week VARCHAR(15) AFTER date_sales;
ALTER TABLE lulu_dubai_sales MODIFY COLUMN discount_amount_aed FLOAT AFTER profit_aed;
ALTER TABLE lulu_dubai_sales MODIFY COLUMN has_discount INT AFTER discount_amount_aed;
ALTER TABLE lulu_dubai_sales MODIFY COLUMN gross_sales_aed FLOAT AFTER discount_pct;
SELECT * FROM lulu_dubai_sales LIMIT 5;

-- Data Validation after cleaning
SELECT COUNT(*) FROM lulu_dubai_sales;  -- 21154 records
SHOW COLUMNS FROM lulu_dubai_sales;
/*
transaction_id	text
date_sales	text
day_of_week	varchar(15)
year_sales	int
month_sales	int
quarter_sales	text
store_branch	text
category	text
sub_category	text
sku	text
product_name	text
price_per_unit_aed	double
quantity	int
discount_pct	int
gross_sales_aed	float
revenue_aed	double
cogs_aed	double
profit_aed	double
discount_amount_aed	float
has_discount	int
payment_method	text
sales_channel	text
customer_segment	text
profit_status	varchar(20)
is_weekend	int
order_size	varchar(10)
*/

-- ANALYSIS ON CLEANED DATASET
-- Total orders by year
SELECT year_sales,COUNT(*) FROM lulu_dubai_sales GROUP BY year_sales;
/*
2022	4784
2023	4701
2024	4260
2025	3917
2026	3492
*/
-- Insights: The number of orders has dropped since the year 2022.

-- Net sales by year
SELECT year_sales,ROUND(SUM(revenue_aed),2) AS total_revenue_aed FROM lulu_dubai_sales GROUP BY year_sales;
/*
2022	2003961.2
2023	1846329.39
2024	1466029.86
2025	1285613.56
2026	1010904.27
*/ -- Insights: The net sales has reduced since the year 2023.

-- STORE-WISE Average Order Value 
SELECT store_branch,ROUND(AVG(revenue_aed),2) AS aov FROM lulu_dubai_sales GROUP BY store_branch ORDER BY aov DESC; 
/*
Karama	387.13
Al Qusais	372
Al Barsha	357.91
Silicon Central	355.11
Al Nahda	348.72
Festival City	334.13
*/  -- Insights: Festival City had lowest AOV.

-- YEAR-WISE Average Order Value
SELECT year_sales,
ROUND(AVG(revenue_aed),2) AS aov 
FROM lulu_dubai_sales 
GROUP BY year_sales;
/*
2022	418.89
2023	392.75
2024	344.14
2025	328.21
2026	289.49
*/ -- Insights: The AOV keeps on decreasing since 2023 and the lowest AOV is in the year 2026.

-- Sales growth rate
WITH RevenueCTE AS (
	SELECT 
    year_sales,ROUND(SUM(revenue_aed),2) AS total_revenue_aed 
    FROM lulu_dubai_sales 
    GROUP BY year_sales
),
LagYearRevenueCTE AS (
	SELECT *,ROUND(LAG(total_revenue_aed,1,0) OVER(ORDER BY year_sales),2) AS previous_year_revenue_aed FROM RevenueCTE
)
SELECT *,
ROUND(((total_revenue_aed-previous_year_revenue_aed)/previous_year_revenue_aed)*100,2) AS growth_rate 
FROM LagYearRevenueCTE;
/*
2022	2003961.2	0	
2023	1846329.39	2003961.2	-7.87
2024	1466029.86	1846329.39	-20.6
2025	1285613.56	1466029.86	-12.31
2026	1010904.27	1285613.56	-21.37
*/ -- Growth rate has declined more than 20% in the year 2024 and 2026

-- Revenue Growth rate by year and quarter
WITH YearQuarterWiseRevenueCTE AS (
	SELECT 
    year_sales,quarter_sales,
    ROUND(SUM(revenue_aed) OVER(PARTITION BY year_sales,quarter_sales ORDER BY year_sales),2) AS total_revenue_aed,
    ROW_NUMBER() OVER(PARTITION BY year_sales,quarter_sales ORDER BY year_sales) AS rowNum 
    FROM lulu_dubai_sales
),
LagQuarterRevenueCTE AS (
	SELECT 
    year_sales,quarter_sales,total_revenue_aed,
    LAG(total_revenue_aed) OVER(PARTITION BY year_sales) AS prev_quarter_revenue_aed 
    FROM YearQuarterWiseRevenueCTE 
    WHERE rowNum=1
)
SELECT 
year_sales,quarter_sales,total_revenue_aed,
ROUND(((total_revenue_aed-prev_quarter_revenue_aed)/prev_quarter_revenue_aed)*100,2) 
	AS revenue_growth_rate_pct  
FROM LagQuarterRevenueCTE;
/* 
2022	Q1	530159.21	
2022	Q2	452596.65	-14.63
2022	Q3	465357.02	2.82
2022	Q4	555848.32	19.45
2023	Q1	472677.3	
2023	Q2	444854.48	-5.89
2023	Q3	430485.6	-3.23
2023	Q4	498312.01	15.76
2024	Q1	377856.56	
2024	Q2	340669.93	-9.84
2024	Q3	331344.73	-2.74
2024	Q4	416158.64	25.6
2025	Q1	322054.04	
2025	Q2	333598.41	3.58
2025	Q3	303273.3	-9.09
2025	Q4	326687.81	7.72
2026	Q1	282277.54	
2026	Q2	249753.13	-11.52
2026	Q3	250524.35	0.31
2026	Q4	228349.25	-8.85
*/

-- Profit growth rate by year (or) Profit Year-over-Year
WITH ProfitYearWiseCTE AS (
	SELECT 
    year_sales,ROUND(SUM(profit_aed),2) AS total_profit_aed 
    FROM lulu_dubai_sales 
    GROUP BY year_sales
),
PrevYearProfitCTE AS (
	SELECT *,
    LAG(total_profit_aed) OVER(ORDER BY year_sales) AS prev_year_profit_aed 
    FROM ProfitYearWiseCTE
)
SELECT *,
ROUND(((total_profit_aed-prev_year_profit_aed)/prev_year_profit_aed)*100,2) AS total_profit_aed 
FROM PrevYearProfitCTE;
/*
2022	373900.87		
2023	307704.39	373900.87	-17.7
2024	179774.85	307704.39	-41.58
2025	88920.87	179774.85	-50.54
2026	58823.82	88920.87	-33.85 */
-- Insights: Total profit has reduced to more than 40% in the year 2024 and 2025

-- NET SALES by store branch (or) Total revenue by store branch
SELECT 
store_branch,ROUND(SUM(revenue_aed),2) AS total_revenue_aed 
FROM lulu_dubai_sales 
GROUP BY store_branch 
ORDER BY total_revenue_aed DESC;
/*
Al Barsha	1763436.71
Silicon Central	1653040.15
Al Qusais	1337718.93
Karama	1120348.47
Al Nahda	961776.7
Festival City	776517.32
*/  -- Al Barsha branch has the highest net sales, whereas the store at Festival City has the lowest net sales between 2022 and 2026.

-- Revenue Growth Year-Over-Year Quarterly analysis in Festival City branch between 2023 & 2024
WITH RevenueQuart2023 AS (
	SELECT 
    year_sales,quarter_sales,
    ROUND(SUM(revenue_aed) OVER(PARTITION BY year_sales,quarter_sales),2) AS revenue_2023,
    ROW_NUMBER() OVER(PARTITION BY year_sales,quarter_sales) AS rowNum2023 
    FROM lulu_dubai_sales 
    WHERE year_sales=2023 AND store_branch LIKE 'Festival City'
),
RevenueQuart2024 AS (
	SELECT year_sales,quarter_sales,
    ROUND(SUM(revenue_aed) OVER(PARTITION BY year_sales,quarter_sales),2) AS revenue_2024,
    ROW_NUMBER() OVER(PARTITION BY year_sales,quarter_sales) AS rowNum2024 
    FROM lulu_dubai_sales 
    WHERE year_sales=2024 AND store_branch LIKE 'Festival City'
),
QOQ2023CTE AS (
	SELECT year_sales,quarter_sales,revenue_2023 FROM RevenueQuart2023 WHERE rowNum2023=1
),
QOQ2024CTE AS (
	SELECT year_sales,quarter_sales,revenue_2024 FROM RevenueQuart2024 WHERE rowNum2024=1
),
RevenueGrowthCTE AS (
	SELECT 
    QOQ2023CTE.quarter_sales,QOQ2023CTE.revenue_2023,QOQ2024CTE.revenue_2024 
    FROM QOQ2023CTE INNER JOIN QOQ2024CTE 
    ON QOQ2023CTE.quarter_sales=QOQ2024CTE.quarter_sales
)
SELECT *,
ROUND(((revenue_2024-revenue_2023)/revenue_2023)*100,2) AS growth_rate_pct 
FROM RevenueGrowthCTE;
SELECT * FROM lulu_dubai_sales;
/*
Q1	48563.48	31528.05	-35.08
Q2	54098.45	34540.45	-36.15
Q3	48147.63	36272.02	-24.66
Q4	47684.96	28816.51	-39.57
*/  -- Insights: Revenue in Festival City branch has reduced in all quarters of 2024 comparing with equivalent quarter in 2023. 
-- Q1, Q2, Q4 had more decline in revenue growth.

-- TOTAL REVENUE BY CATEGORIES
SELECT category,
ROUND(SUM(revenue_aed),2) AS total_revenue_aed 
FROM lulu_dubai_sales 
GROUP BY category 
ORDER BY total_revenue_aed DESC;
/*
Electronics	5833803.1
Home & living	1207909.94
Groceries & Fresh foods	571125.24
*/   -- Groceries & Fresh foods have generated the lowest revenue overall.

-- Overall Total revenue in Groceries & Fresh food by sub-categories
SELECT 
sub_category,ROUND(SUM(revenue_aed),2) AS total_revenue_aed 
FROM lulu_dubai_sales 
WHERE category LIKE 'Groceries & Fresh foods' 
GROUP BY sub_category 
ORDER BY total_revenue_aed DESC;
/*
Pantry Staples	241790.54
Dairy & Bakery	124084.02
Beverages	116578.45
Fresh Produce	88672.23
*/


-- Total revenue in the store at Festival City branch by category
SELECT 
category,ROUND(SUM(revenue_aed),2) AS total_revenue_aed 
FROM lulu_dubai_sales 
WHERE store_branch LIKE 'Festival City' 
GROUP BY category 
ORDER BY total_revenue_aed DESC;
/*
Electronics	584407.02
Home & living	126827.89
Groceries & Fresh foods	65282.41
*/   -- Groceries & Fresh foods have generated the lowest revenue in Festival City branch.

-- Total Revenue in Festival City branch between 2022 and 2026 by product categories
SELECT sub_category,
ROUND(SUM(revenue_aed),2) AS total_revenue_aed 
FROM lulu_dubai_sales 
WHERE store_branch LIKE 'Festival City' 
GROUP BY sub_category 
ORDER BY total_revenue_aed DESC;
/*
Laptops & Tablets	298278.41
Smartphones	144397.23
Home Appliances	126304.14
Home Decor	43667.02
Bedding & Bath	32334.49
Pantry Staples	29916.57
Storage & Furniture	26692.96
Kitchenware	24133.42
Accessories	15427.24
Beverages	12929.57
Dairy & Bakery	12819.51
Fresh Produce	9616.76
*/  -- The total revenue in Festival City is less for Fresh produce

-- Year-wise Total Revenue in Festival City store
SELECT 
year_sales,
ROUND(SUM(revenue_aed),2) AS total_revenue_aed 
FROM lulu_dubai_sales 
WHERE store_branch LIKE 'Festival City' 
GROUP BY year_sales 
ORDER BY total_revenue_aed DESC;
/*
2022	225073.53
2023	198494.52
2024	131157.03
2025	128705.44
2026	93086.8
*/

-- Total revenue in 2024 by store branch
SELECT store_branch,ROUND(SUM(revenue_aed),2) AS total_revenue_aed 
FROM lulu_dubai_sales WHERE year_sales=2024 
GROUP BY store_branch 
ORDER BY total_revenue_aed DESC;
/*
Al Barsha	352561.04
Silicon Central	339189.68
Al Qusais	271318.57
Karama	204288.46
Al Nahda	167515.08
Festival City	131157.03
*/

--  {{Deep diving into the revenue decline at Festival City branch}}
-- REVENUE Growth rate in Festival City Quarter-wise between 2022 and 2026
WITH FestivalCityYearQuarterRevCTE AS (
	SELECT *,
    SUM(revenue_aed) OVER(PARTITION BY year_sales,quarter_sales ORDER BY year_sales) AS total_revenue_aed,
    ROW_NUMBER() OVER(PARTITION BY year_sales,quarter_sales ORDER BY year_sales) AS rowNum 
    FROM lulu_dubai_sales 
    WHERE store_branch LIKE 'Festival City'
),
PrevQuarterRevCTE AS (
	SELECT 
    year_sales,quarter_sales,store_branch,ROUND(total_revenue_aed,2) AS total_revenue_aed,
    ROUND(LAG(total_revenue_aed) OVER(ORDER BY year_sales),2) AS prev_quarter_rev_aed 
    FROM FestivalCityYearQuarterRevCTE 
    WHERE rowNum=1
)
SELECT year_sales,quarter_sales,store_branch,total_revenue_aed,
ROUND(((total_revenue_aed-prev_quarter_rev_aed)/prev_quarter_rev_aed)*100,2) AS revenue_growth_rate_pct 
FROM PrevQuarterRevCTE;
/*
2022	Q1	Festival City	62078.08	
2022	Q2	Festival City	50138.14	-19.23
2022	Q3	Festival City	45995.22	-8.26
2022	Q4	Festival City	66862.09	45.37
2023	Q1	Festival City	48563.48	-27.37
2023	Q2	Festival City	54098.45	11.4
2023	Q3	Festival City	48147.63	-11
2023	Q4	Festival City	47684.96	-0.96
2024	Q1	Festival City	31528.05	-33.88
2024	Q2	Festival City	34540.45	9.55
2024	Q3	Festival City	36272.02	5.01
2024	Q4	Festival City	28816.51	-20.55
2025	Q1	Festival City	26753.38	-7.16
2025	Q2	Festival City	26945.77	0.72
2025	Q3	Festival City	41245.75	53.07
2025	Q4	Festival City	33760.54	-18.15
2026	Q1	Festival City	31916.51	-5.46
2026	Q2	Festival City	27703.41	-13.2
2026	Q3	Festival City	17452.16	-37
2026	Q4	Festival City	16014.72	-8.24

Insights: Highest decline in growth rate in Festival City branch occured in 
Q1 & Q4 of 2024 which is 33.8% and 20.5%, 
and also in Q4 of year 2025 which is 18.15%
*/

-- Average Order Value rate in Festival City Quarter-Over-Quarter
WITH AverageOrderValueYearQuarterCTE AS (
	SELECT 
    year_sales,quarter_sales,store_branch,
    ROUND(AVG(revenue_aed) OVER(PARTITION BY year_sales,quarter_sales),2) AS aov,
    ROW_NUMBER() OVER(PARTITION BY year_sales,quarter_sales ORDER BY year_sales,quarter_sales) AS rowNum 
    FROM lulu_dubai_sales 
    WHERE store_branch LIKE 'Festival City'
),
LagAvgOrderValueCTE AS (
	SELECT year_sales,quarter_sales,store_branch,aov,
    LAG(aov) OVER(ORDER BY year_sales,quarter_sales) AS lagAOV 
    FROM AverageOrderValueYearQuarterCTE 
    WHERE rowNum=1
)
SELECT *,ROUND(((aov-lagAOV)/lagAOV)*100,2) AS aov_pct FROM LagAvgOrderValueCTE;
/*
2022	Q1	Festival City	431.1		
2022	Q2	Festival City	343.41	431.1	-20.34
2022	Q3	Festival City	367.96	343.41	7.15
2022	Q4	Festival City	425.87	367.96	15.74
2023	Q1	Festival City	376.46	425.87	-11.6
2023	Q2	Festival City	432.79	376.46	14.96
2023	Q3	Festival City	394.65	432.79	-8.81
2023	Q4	Festival City	361.25	394.65	-8.46
2024	Q1	Festival City	244.4	361.25	-32.35
2024	Q2	Festival City	411.2	244.4	68.25
2024	Q3	Festival City	335.85	411.2	-18.32
2024	Q4	Festival City	228.7	335.85	-31.9
2025	Q1	Festival City	257.24	228.7	12.48
2025	Q2	Festival City	254.21	257.24	-1.18
2025	Q3	Festival City	420.87	254.21	65.56
2025	Q4	Festival City	318.5	420.87	-24.32
2026	Q1	Festival City	325.68	318.5	2.25
2026	Q2	Festival City	282.69	325.68	-13.2
2026	Q3	Festival City	210.27	282.69	-25.62
2026	Q4	Festival City	153.99	210.27	-26.77
*/ -- Insights: Q1 and Q4 of 2024, Q4 of 2025, and Q3 of 2026 has higher drop of AOV in the Festival City branch.

-- AOV of sub-categories sold in Festival City branch in 2024 and 2026
WITH AovYearSubcategoryCTE AS ( 
SELECT 
year_sales,store_branch,sub_category,
ROUND(AVG(revenue_aed) OVER(PARTITION BY year_sales,sub_category),2) AS aov,
ROW_NUMBER() OVER(PARTITION BY year_sales,sub_category) AS rowNum  
FROM lulu_dubai_sales 
WHERE 
	store_branch LIKE 'Festival City' AND 
    (year_sales=2023 OR year_sales=2024 OR year_sales=2026)
),
LagAovCTE AS(
	SELECT *,LAG(aov) OVER(PARTITION BY sub_category ORDER BY year_sales) AS lagAov 
    FROM AovYearSubCategoryCTE 
    WHERE rowNum=1 
    ORDER BY sub_category
),
AovRateCTE AS (
	SELECT *,
    ROUND(((aov-lagAov)/lagAov)*100,2) AS aov_rate_pct 
    FROM LagAovCTE
)
SELECT year_sales,store_branch,sub_category,aov,aov_rate_pct FROM AovRateCTE WHERE year_sales>=2024;
/*
2024	Festival City	Accessories	125.26	-20.7
2026	Festival City	Accessories	142.73	13.95
2024	Festival City	Bedding & Bath	195.96	-31.65
2026	Festival City	Bedding & Bath	199.73	1.92
2024	Festival City	Beverages	46.1	1.3
2026	Festival City	Beverages	55.96	21.39
2024	Festival City	Dairy & Bakery	35.59	9.37
2026	Festival City	Dairy & Bakery	39.93	12.19
2024	Festival City	Fresh Produce	27.71	11.73
2026	Festival City	Fresh Produce	29.22	5.45
2024	Festival City	Home Appliances	932.08	-31.17
2026	Festival City	Home Appliances	1125.95	20.8
2024	Festival City	Home Decor	249.83	-22.61
2026	Festival City	Home Decor	292.83	17.21
2024	Festival City	Kitchenware	174.88	-18.22
2026	Festival City	Kitchenware	204.7	17.05
2024	Festival City	Laptops & Tablets	2519.66	-8.46
2026	Festival City	Laptops & Tablets	2018.11	-19.91
2024	Festival City	Pantry Staples	72.47	1.76
2026	Festival City	Pantry Staples	86.73	19.68
2024	Festival City	Smartphones	1518.18	8.72
2026	Festival City	Smartphones	2045.05	34.7
2024	Festival City	Storage & Furniture	231.96	2.87
2026	Festival City	Storage & Furniture	253.22	9.17
*/
/*
Insights: In year 2024, the AOV of the sub-categories with more than 20% decline in the Festival City are: 
Accessories = 20.7%
Bedding & Bath = 31.65%
Home Appliances = 31.17%
Home Decor = 22.61%
In year 2026, the AOV of sub-categories with more than 20% decline in Festival City branch are,
Laptops & Tablets = approx 19.91%
Sub-categories with reduced AOV percentage in both 2024 and 2026 in Festival City branch is Laptops % Tablets.
*/


-- Top 10 Least sold groceries & fresh food products in Festival City branch in 2024
SELECT product_name,SUM(quantity) AS total_qty 
FROM lulu_dubai_sales 
WHERE 
	store_branch LIKE 'Festival City' AND 
    year_sales=2024 AND 
    category LIKE 'Groceries & Fresh foods' 
GROUP BY product_name 
ORDER BY total_qty LIMIT 10;
/*
Arabic Coffee Blend (250g)	28
Cavendish Bananas (1kg)	29
Mineral Water (12x1.5L)	33
Whole Wheat Pasta (500g)	39
Extra Virgin Olive Oil (1L)	40
Fresh Orange Juice (1L)	41
Greek Yogurt (500g)	45
Fresh Strawberries (250g)	45
Local Tomatoes (1kg)	46
Cheddar Cheese Block (400g)	46
*/


-- Top 5 LEAST SOLD Products by store branch in 2024
WITH StoreWiseProductTotalQtyCTE AS (
	SELECT *,
    SUM(quantity) OVER(PARTITION BY store_branch,product_name ORDER BY month_sales) AS total_qty,
    ROW_NUMBER() OVER(PARTITION BY store_branch,product_name ORDER BY month_sales) AS rowNum 
    FROM lulu_dubai_sales 
    WHERE 
	year_sales=2024 
    AND 
	category LIKE 'Groceries & Fresh foods'
),
Bottom5TotalQtyStoreWiseCTE AS (
	SELECT 
    store_branch,year_sales,product_name,total_qty,
    ROW_NUMBER() OVER(PARTITION BY store_branch ORDER BY total_qty) AS rowNumByTotalQty 
    FROM StoreWiseProductTotalQtyCTE 
    WHERE rowNum=1
)
SELECT 
store_branch,year_sales,product_name,total_qty 
FROM Bottom5TotalQtyStoreWiseCTE 
WHERE rowNumByTotalQty<=5;
/*
Al Barsha	2024	Cheddar Cheese Block (400g)	1
Al Barsha	2024	Mineral Water (12x1.5L)	3
Al Barsha	2024	Basmati Rice (5kg)	4
Al Barsha	2024	Fresh Strawberries (250g)	8
Al Barsha	2024	Cavendish Bananas (1kg)	9
Al Nahda	2024	Extra Virgin Olive Oil (1L)	1
Al Nahda	2024	Fresh Whole Milk (2L)	1
Al Nahda	2024	Fresh Strawberries (250g)	2
Al Nahda	2024	Cavendish Bananas (1kg)	2
Al Nahda	2024	Fresh Orange Juice (1L)	3
Al Qusais	2024	Cavendish Bananas (1kg)	2
Al Qusais	2024	Mineral Water (12x1.5L)	2
Al Qusais	2024	Basmati Rice (5kg)	3
Al Qusais	2024	Cheddar Cheese Block (400g)	4
Al Qusais	2024	Fresh Orange Juice (1L)	4
Festival City	2024	Organic Avocados (500g)	1
Festival City	2024	Extra Virgin Olive Oil (1L)	2
Festival City	2024	Arabic Flatbread (Pack)	3
Festival City	2024	Basmati Rice (5kg)	3
Festival City	2024	Whole Wheat Pasta (500g)	3
Karama	2024	Whole Wheat Pasta (500g)	3
Karama	2024	Mineral Water (12x1.5L)	3
Karama	2024	Organic Avocados (500g)	3
Karama	2024	Fresh Orange Juice (1L)	4
Karama	2024	Greek Yogurt (500g)	4
Silicon Central	2024	Fresh Orange Juice (1L)	2
Silicon Central	2024	Arabic Coffee Blend (250g)	5
Silicon Central	2024	Fresh Strawberries (250g)	5
Silicon Central	2024	Cavendish Bananas (1kg)	6
Silicon Central	2024	Greek Yogurt (500g)	7
*/

-- Total orders in 2024 by payment method
SELECT payment_method,COUNT(*) AS total_orders FROM lulu_dubai_sales 
WHERE year_sales=2024 AND store_branch LIKE 'Festival City' 
GROUP BY payment_method;
/*
Cash	87
Lulu Happiness Points	40
Card	242
Digital Wallet	78
*/  

-- Total orders in 2024 by sales channel
SELECT sales_channel,COUNT(*) FROM lulu_dubai_sales WHERE year_sales=2024 GROUP BY sales_channel;
/*
In-Store	3407
Online / Delivery	853
*/
 

-- Quarter-wise Total orders in Festival City branch in the year 2024 by sales channel
WITH QuarterSalesChannelTotalOrdersCTE AS (
	SELECT quarter_sales,sales_channel,
    COUNT(*) OVER(PARTITION BY quarter_sales,sales_channel ORDER BY quarter_sales) AS total_orders,
    ROW_NUMBER() OVER(PARTITION BY quarter_sales,sales_channel ORDER BY quarter_sales) AS rowNum 
    FROM lulu_dubai_sales 
    WHERE year_sales=2024 AND store_branch LIKE 'Festival City'
)
SELECT quarter_sales,sales_channel,total_orders 
FROM QuarterSalesChannelTotalOrdersCTE 
WHERE rowNum=1;
/*
Q1	In-Store	105
Q1	Online / Delivery	24
Q2	In-Store	65
Q2	Online / Delivery	19
Q3	In-Store	86
Q3	Online / Delivery	22
Q4	In-Store	99
Q4	Online / Delivery	27
*/
-- Insights: Most of the orders are In-store orders.

-- TOP 4 Least sold products by discount availability in Festival City branch in Q1 & Q4 of 2024
WITH DiscountQuarterProductTotalQtyCTE AS (
	SELECT *,
    SUM(quantity) OVER(PARTITION BY has_discount,quarter_sales,product_name) AS total_qty 
    FROM lulu_dubai_sales 
    WHERE 
		year_sales=2024 AND 
		store_branch LIKE 'Festival City' AND 
        category LIKE 'Groceries & Fresh foods' AND 
        (quarter_sales LIKE 'Q1' OR quarter_sales LIKE 'Q4')
),
TotalQtySortCTE AS (
	SELECT *,
    ROW_NUMBER() OVER(PARTITION BY has_discount,quarter_sales,product_name ORDER BY total_qty) AS rowNum 
    FROM DiscountQuarterProductTotalQtyCTE
),
SortTotalQtyQuarterwiseCTE AS (
	SELECT has_discount,quarter_sales,product_name,total_qty,
    ROW_NUMBER() OVER(PARTITION BY has_discount,quarter_sales ORDER BY total_qty) AS rowNum2 
    FROM TotalQtySortCTE 
    WHERE rowNum=1
)
SELECT has_discount,quarter_sales,product_name,total_qty FROM SortTotalQtyQuarterwiseCTE WHERE rowNum2<5;
/*
0	Q1	Organic Avocados (500g)	1
0	Q1	Arabic Flatbread (Pack)	3
0	Q1	Cavendish Bananas (1kg)	4
0	Q1	Basmati Rice (5kg)	6
0	Q4	Greek Yogurt (500g)	1
0	Q4	Mineral Water (12x1.5L)	2
0	Q4	Fresh Strawberries (250g)	5
0	Q4	Arabic Coffee Blend (250g)	6
1	Q1	Fresh Whole Milk (2L)	1
1	Q1	Greek Yogurt (500g)	1
1	Q1	Organic Avocados (500g)	1
1	Q1	Local Tomatoes (1kg)	2
1	Q4	Arabic Coffee Blend (250g)	1
1	Q4	Fresh Orange Juice (1L)	2
1	Q4	Cheddar Cheese Block (400g)	3
1	Q4	Fresh Strawberries (250g)	4
*/
/* 
   Insights: Organic Avocados (500g), 
   Cavendish Bananas (1kg), 
   Fresh Strawberries (250g) and 
   Arabic coffee blend 
   are the MOST LEAST SOLD items in Festival City branch in Q1 & Q4 of 2024 with or without discounts.
*/


-- TOP 3 LEAST SOLD PRODUCTS IN FESTIVAL CITY IN Q1 & Q4 OF 2024 IN SUB-CATEGORIES WHERE AOV DROPPED ABOVE 20%
WITH Top5LeastSoldSubCategoryProdCTE AS (
	SELECT *,SUM(quantity) OVER(PARTITION BY sub_category,product_name ORDER BY sub_category) AS total_qty,
    ROW_NUMBER() OVER(PARTITION BY sub_category,product_name ORDER BY sub_category) AS rowNum 
    FROM lulu_dubai_sales 
    WHERE 
    store_branch LIKE 'Festival City' AND year_sales=2024 AND 
    (quarter_sales LIKE 'Q1' OR quarter_sales LIKE 'Q4') AND 
    sub_category IN ('Accessories','Bedding & Bath','Home Appliances','Home Decor')
)
SELECT sub_category,product_name,total_qty,price_per_unit_aed,year_sales,store_branch   
FROM Top5LeastSoldSubCategoryProdCTE WHERE rowNum=1;
/*
Accessories	Fast Power Bank 20000mAh	1	123.95
Accessories	USB-C 65W Fast Charger	4	81.22
Accessories	Wireless Noise-Canceling Earbuds	5	236.68
Bedding & Bath	Egyptian Cotton Bedsheet King	8	203.91
Bedding & Bath	Luxury Bath Towel Set (4-Pc)	7	150.7
Bedding & Bath	Memory Foam Pillow (Pair)	5	135.14
Home Appliances	55" 4K Smart LED TV"	1	1779.89
Home Appliances	Digital Air Fryer 5L	5	275.49
Home Appliances	Front Load Washing Machine 8kg	3	1519.86
Home Decor	Ceramic Table Lamp	6	118.62
Home Decor	Decorative Wall Mirror	5	195.43
Home Decor	Modern Area Rug (160x230cm)	4	400.03
*/

-- Top 5 Most sold discounted Grocery and fresh food products in 2024 at Festival City branch
WITH Top5MostSoldDiscountProductsCTE AS (
	SELECT product_name,SUM(quantity) AS total_qty 
    FROM lulu_dubai_sales 
    WHERE 
    year_sales=2024 AND 
    store_branch LIKE 'Festival City' AND 
    category LIKE 'Groceries & Fresh foods' AND 
	has_discount=1 
    GROUP BY product_name 
    ORDER BY total_qty DESC
),
DenseRankCTE AS (
	SELECT *,
    DENSE_RANK() OVER(ORDER BY total_qty DESC) AS denseRank 
    FROM Top5MostSoldDiscountProductsCTE
)
SELECT * FROM DenseRankCTE WHERE denseRank<=5;
/*
Greek Yogurt (500g)	24	1
Organic Avocados (500g)	15	2
Fresh Whole Milk (2L)	15	2
Sunflower Cooking Oil (1.5L)	14	3
Cheddar Cheese Block (400g)	12	4
Cavendish Bananas (1kg)	11	5
*/ 


-- TOP 10 Least Sold Grocery & fresh food products without discount in 2024 at Festival City branch
WITH Top10LeastSoldProducts2024FestivalcityCTE AS (
	SELECT 
    product_name,SUM(quantity) AS total_qty 
    FROM lulu_dubai_sales 
    WHERE 
    year_sales=2024 AND 
    store_branch LIKE 'Festival City' AND 
    has_discount=0 AND 
    category LIKE 'Groceries & Fresh foods' 
    GROUP BY product_name 
    ORDER BY total_qty
),
DenseRankCTE AS (
	SELECT *,
    DENSE_RANK() OVER(ORDER BY total_qty) AS denserank 
    FROM Top10LeastSoldProducts2024FestivalcityCTE
)
SELECT * FROM DenseRankCTE WHERE denserank<=10;
/*
Cavendish Bananas (1kg)	18	1         =>
Arabic Coffee Blend (250g)	19	2
Greek Yogurt (500g)	21	3             =>
Mineral Water (12x1.5L)	26	4
Extra Virgin Olive Oil (1L)	32	5
Organic Avocados (500g)	32	5         =>
Cheddar Cheese Block (400g)	34	6     =>
Whole Wheat Pasta (500g)	35	7
Fresh Strawberries (250g)	35	7
Local Tomatoes (1kg)	37	8
Arabic Flatbread (Pack)	38	9
Fresh Orange Juice (1L)	39	10
*/
/* 
Insights: Greek Yogurt (500g), 
Cavendish Bananas (1kg), 
Organic Avocados (500g), and 
Cheddar Cheese Block (400g) 
are the top least sold products without discount 
that are most sold with discount in 2024 at Festival City branch. Let us check the price per unit of these products.
*/

-- Min, Average, Max price of groceries & fresh food products in the Festival City in 2024
SELECT product_name,
ROUND(MIN(price_per_unit_aed),2) AS minimum_price,
ROUND(AVG(price_per_unit_aed),2) AS average_price,
ROUND(MAX(price_per_unit_aed),2) AS maximum_price FROM lulu_dubai_sales 
WHERE year_sales=2024 AND store_branch LIKE 'Festival City' AND category LIKE 'Groceries & Fresh foods' 
GROUP BY product_name 
ORDER BY product_name;
/*
Arabic Coffee Blend (250g)	26.68	27.34	28.09
Arabic Flatbread (Pack)	4.59	4.72	4.86
Basmati Rice (5kg)	38.85	39.85	41.06
Cavendish Bananas (1kg)	7.15	7.33	7.52
Cheddar Cheese Block (400g)	22.5	23.06	23.71
Extra Virgin Olive Oil (1L)	43.09	44.3	45.38
Fresh Orange Juice (1L)	12.74	13	13.41
Fresh Strawberries (250g)	12.23	12.57	12.96
Fresh Whole Milk (2L)	11.73	12.11	12.43
Greek Yogurt (500g)	15.29	15.73	16.19
Local Tomatoes (1kg)	6.63	6.81	6.94
Mineral Water (12x1.5L)	14.27	14.67	15.13
Organic Avocados (500g)	14.84	15.2	15.57
Sunflower Cooking Oil (1.5L)	18.86	19.33	19.97
Whole Wheat Pasta (500g)	8.16	8.41	8.63
*/

-- Average price of Groceries & Fresh food products from the year 2023 at the Festival City branch
CREATE TABLE price_growth_rate_yoy_festivalcity AS 
WITH AvgPriceCTE AS (
	SELECT 
    year_sales,store_branch,product_name,
    ROUND(AVG(price_per_unit_aed) OVER(PARTITION BY year_sales,product_name ORDER BY year_sales,product_name),2) AS avg_price_per_unit,
    ROW_NUMBER() OVER(PARTITION BY year_sales,product_name) AS rowNum  
    FROM lulu_dubai_sales 
    WHERE 
    category LIKE 'Groceries & Fresh foods' AND 
    store_branch LIKE 'Festival City' AND 
    (year_sales>=2023)
),
LagYearAvgPriceCTE AS (
	SELECT *,
    LAG(avg_price_per_unit) 
		OVER(PARTITION BY product_name ORDER BY year_sales) AS prev_year_price_per_unit 
    FROM AvgPriceCTE 
    WHERE rowNum=1
)
SELECT 
year_sales,store_branch,product_name,avg_price_per_unit,
COALESCE(ROUND(((avg_price_per_unit-prev_year_price_per_unit)/prev_year_price_per_unit)*100,2),0) AS price_growth_rate_pct 
FROM LagYearAvgPriceCTE;
-- Retrieving only the products whose unit price has increased above 2% in 2024 & 2026 at the Festival City store
SELECT * FROM price_growth_rate_yoy_festivalcity 
WHERE 
price_growth_rate_pct>2 AND 
(year_sales=2024 OR year_sales=2026);
/*
2024	Festival City	Arabic Coffee Blend (250g)	27.34	3.76
2026	Festival City	Arabic Coffee Blend (250g)	28.61	2.88
2024	Festival City	Arabic Flatbread (Pack)	4.72	2.16
2026	Festival City	Arabic Flatbread (Pack)	4.94	2.28
2024	Festival City	Basmati Rice (5kg)	39.85	2.36
2026	Festival City	Basmati Rice (5kg)	42.02	3.29
2024	Festival City	Cavendish Bananas (1kg)	7.33	1.81
2026	Festival City	Cavendish Bananas (1kg)	7.72	2.39
2024	Festival City	Cheddar Cheese Block (400g)	23.06	2.08
2026	Festival City	Cheddar Cheese Block (400g)	23.99	1.48
2024	Festival City	Extra Virgin Olive Oil (1L)	44.3	3.55
2026	Festival City	Extra Virgin Olive Oil (1L)	46.03	1.59
2024	Festival City	Fresh Orange Juice (1L)	13	1.88
2026	Festival City	Fresh Orange Juice (1L)	13.8	3.68
2024	Festival City	Fresh Strawberries (250g)	12.57	1.86
2026	Festival City	Fresh Strawberries (250g)	13.15	1.62
2024	Festival City	Fresh Whole Milk (2L)	12.11	2.71
2026	Festival City	Fresh Whole Milk (2L)	12.69	2.42
2024	Festival City	Greek Yogurt (500g)	15.73	2.74
2026	Festival City	Greek Yogurt (500g)	16.54	2.54
2024	Festival City	Local Tomatoes (1kg)	6.81	2.87
2026	Festival City	Local Tomatoes (1kg)	7.15	1.71
2024	Festival City	Mineral Water (12x1.5L)	14.67	2.23
2026	Festival City	Mineral Water (12x1.5L)	15.5	2.85
2024	Festival City	Organic Avocados (500g)	15.2	2.77
2026	Festival City	Organic Avocados (500g)	16	3.23
2024	Festival City	Sunflower Cooking Oil (1.5L)	19.33	2.11
2026	Festival City	Sunflower Cooking Oil (1.5L)	20.32	2.78
2024	Festival City	Whole Wheat Pasta (500g)	8.41	2.31
2026	Festival City	Whole Wheat Pasta (500g)	8.84	2.55
*/ 
/* Insights: The price of groceries & fresh foods in Festival City branch in the year 2024 
has increased by 2% and above is one of the factors for revenue drop in the year 2024.
The average price of 500g Organic Avocados has increased by 2.77% & 3.23% in 2024 & 2026.
The average price of Greek Yogurt has increased by 2.7% & 2.5% in 2024 & 2026.
Greek Yogurt (500g) & Organic Avocados (500g) are among the top 5 least sold fresh foods in 2024 at the Festival City branch.
*/

-- Total Orders in Festival City branch in 2024 by day of week
SELECT 
day_of_week,COUNT(*) AS total_orders 
FROM lulu_dubai_sales 
WHERE 
year_sales=2024 AND store_branch LIKE 'Festival City' 
GROUP BY day_of_week 
ORDER BY total_orders;
/*
Thursday	55
Tuesday	59
Wednesday	61
Monday	62
Friday	66
Saturday	71
Sunday	73
*/

-- Average Order Value (AOV) by customer segment in Festival City branch quarter-wise in 2024 & 2026
WITH AovQuarterCustomerSegmentCTE AS (
	SELECT 
    quarter_sales,customer_segment,store_branch,year_sales,
    ROUND(AVG(revenue_aed) OVER(PARTITION BY year_sales,quarter_sales,customer_segment ORDER BY year_sales,quarter_sales),2) AS aov_aed,
    ROW_NUMBER() OVER(PARTITION BY year_sales,quarter_sales,customer_segment ORDER BY quarter_sales) AS rowNum 
    FROM lulu_dubai_sales 
    WHERE (year_sales=2024 OR year_sales=2026) AND store_branch LIKE 'Festival City'
)
SELECT quarter_sales,customer_segment,store_branch,year_sales,aov_aed 
FROM AovQuarterCustomerSegmentCTE WHERE rowNum=1;
/*
Q1	Lulu Happiness Member	Festival City	2024	263.98
Q1	Regular	Festival City	2024	239.01
Q1	Wholesale / Bulk	Festival City	2024	175.14
Q2	Lulu Happiness Member	Festival City	2024	318.86
Q2	Regular	Festival City	2024	499.12
Q2	Wholesale / Bulk	Festival City	2024	455.25
Q3	Lulu Happiness Member	Festival City	2024	249.69
Q3	Regular	Festival City	2024	416.04
Q3	Wholesale / Bulk	Festival City	2024	230.07
Q4	Lulu Happiness Member	Festival City	2024	269.7
Q4	Regular	Festival City	2024	187.73
Q4	Wholesale / Bulk	Festival City	2024	283.23
Q1	Lulu Happiness Member	Festival City	2026	456.92
Q1	Regular	Festival City	2026	255.66
Q1	Wholesale / Bulk	Festival City	2026	56.48
Q2	Lulu Happiness Member	Festival City	2026	296.41
Q2	Regular	Festival City	2026	277.23
Q2	Wholesale / Bulk	Festival City	2026	204.73
Q3	Lulu Happiness Member	Festival City	2026	227.08
Q3	Regular	Festival City	2026	108.82
Q3	Wholesale / Bulk	Festival City	2026	920.83
Q4	Lulu Happiness Member	Festival City	2026	171.97
Q4	Regular	Festival City	2026	138.04
Q4	Wholesale / Bulk	Festival City	2026	164.91
*/
/*  Insights:
    - The AOV is less in Q1 and Q4 with less than 300 AED.
	- In Q1 2024, the wholesale/bulk customers have the lowest AOV of around 175 AED
	- In Q4 2024, the regular customers have the lowest AOV of around 187 AED
    - In Q1 & Q4 2024, the minimum AOV of Lulu Happiness membership customers is 250 AED.
    - In Q2 & Q3 2024, the regular customers have AOV of above 499 AED and 416 AED. 
    - In Q3 & Q4 2026, the AOV of regular customers are less than 140 AED.
    Recommendation: 
    - Introduce the regular customers about benefits of Lulu Happiness membership which encourages them to 
    purchase from Lulu hypermarkets again and again.
    - Increase advertisement about Lulu Happiness membership and the offers & discounts associated with it.
*/

-- Order size in Festival City branch in 2024 by regular customers
SELECT order_size,COUNT(*) AS total_orders FROM lulu_dubai_sales 
WHERE 
year_sales=2024 AND 
customer_segment LIKE 'Regular' AND 
store_branch LIKE 'Festival City' 
GROUP BY order_size ORDER BY total_orders;
/*
Bulk	16
Single	100
Medium	108
*/

-- Total orders by discount availability in 2024 at the Festival City branch
SELECT 
has_discount,COUNT(*) AS total_orders 
FROM lulu_dubai_sales 
WHERE year_sales=2024 AND store_branch LIKE 'Festival City' 
GROUP BY has_discount;
/*
0	248  (No discount)
1	199  (Has discount)
*/

-- Share of discount availability Year-Over-Year in Festival City
WITH TotalOrdersYearsCTE AS (
	SELECT *,
    COUNT(*) OVER(PARTITION BY year_sales,has_discount ORDER BY year_sales) AS total_orders,
    ROW_NUMBER() OVER(PARTITION BY year_sales,has_discount ORDER BY year_sales) AS rowNum 
    FROM lulu_dubai_sales 
    WHERE store_branch LIKE 'Festival City'
),
AnnualTotalOrdersCTE AS (
	SELECT 
    year_sales,has_discount,total_orders,
    SUM(total_orders) OVER(PARTITION BY year_sales) AS annual_total_orders,
    store_branch 
    FROM TotalOrdersYearsCTE WHERE rowNum=1
)
SELECT 
year_sales,
CASE WHEN has_discount=0 THEN 'No' ELSE 'Yes' END AS discount,total_orders,
ROUND(((total_orders/annual_total_orders)*100),2) AS order_share_pct 
FROM AnnualTotalOrdersCTE;
/*
2022	No	353	61.71
2022	Yes	219	38.29
2023	No	334	65.75
2023	Yes	174	34.25
2024	No	248	55.48
2024	Yes	199	44.52
2025	No	219	52.90
2025	Yes	195	47.10
2026	No	211	55.09
2026	Yes	172	44.91
*/  
/*
Insights: 
- The share of orders with discounts have increased in 2024 significant 
which denotes that customers placed orders on items with discounts. 
- This can be due to the increase in unit price of products above 2%
*/

-- Total quantity sold in 2024 at the Festival City branch by discount percentage
SELECT 
discount_pct,SUM(quantity) AS total_qty FROM lulu_dubai_sales 
WHERE year_sales=2024 AND store_branch LIKE 'Festival City' AND has_discount=1 
GROUP BY discount_pct 
ORDER BY discount_pct;
/*
5	145
10	111
15	32
20	23
25	4
*/  

-- TOTAL QUANTITY OF PRODUCTS SOLD WITH DISCOUNTS IN Q1 & Q4 2024 AT THE Festival City branch
SELECT 
product_name,SUM(quantity) AS total_qty 
FROM lulu_dubai_sales 
WHERE year_sales=2024 AND store_branch LIKE 'Festival City' AND has_discount=1 AND quarter_sales IN ('Q1','Q4') 
GROUP BY product_name 
ORDER BY total_qty DESC;
/*
Greek Yogurt (500g)	19
Organic Avocados (500g)	13
Sunflower Cooking Oil (1.5L)	12
Fresh Whole Milk (2L)	11
Fresh Strawberries (250g)	10
Mineral Water (12x1.5L)	7
Stackable Wardrobe Organizer	6
Egyptian Cotton Bedsheet King	6
3-Tier Modular Storage Rack	5
Ceramic Table Lamp	5
Luxury Bath Towel Set (4-Pc)	5
Decorative Wall Mirror	5
Cavendish Bananas (1kg)	5
Foldable Study Desk	5
Basmati Rice (5kg)	5
Modern Area Rug (160x230cm)	4
14" Everyday Laptop i5"	4
Arabic Coffee Blend (250g)	4
Stainless Steel Cutlery Set (24-Pc)	4
Whole Wheat Pasta (500g)	4
Arabic Flatbread (Pack)	4
Digital Air Fryer 5L	4
Non-Stick Cookware Set (7-Pc)	4
Wireless Noise-Canceling Earbuds	3
Front Load Washing Machine 8kg	3
USB-C 65W Fast Charger	3
Cheddar Cheese Block (400g)	3
Glass Food Storage Set (5-Pc)	2
Memory Foam Pillow (Pair)	2
Mid-Range 5G Smartphone 128GB	2
Local Tomatoes (1kg)	2
10.9" Wi-Fi Tablet 64GB"	2
Fresh Orange Juice (1L)	2
Budget Smartphone 64GB	1
55" 4K Smart LED TV"	1
*/
/*
Insights: 
- Other than the huge electronics purchase, the total quantity of Fresh produces purchased with discounts in Q1 & Q4 of 2024 are the 
least sold fresh produces without discounts. This denotes that the rise in unit price by more than 2% in the year 2024 made the customers 
to purchase when in discounts only.
Business Recommendations:
- Test reducing the unit price of these fresh produces than it is in 2024 in Festival City branch.
- Provide discounts for purchasing more than medium or bulk quantities 
which increases the AOV of wholesale/bulk customer segment.
- Provide introductory offers upto a specific period of months to regular customers 
converted to Lulu Happiness membership apart from the points for Groceries & Fresh produce
*/

-- AOV by discount availability in Festival City branch in 2024
SELECT has_discount,
AVG(revenue_aed) AS aov_aed
FROM lulu_dubai_sales 
WHERE year_sales=2024 AND store_branch LIKE 'Festival City' 
GROUP BY has_discount;
/*
0	261.5625403225808 (No discount)
1	333.1131658291456 (Has discount)
*/  -- Insights: The AOV is higher with discounted orders, and less with the non-discounted orders in Festival City branch in 2024.

-- UPT (or) Units Per Transaction in Festival City branch in the year 2024
SELECT 
ROUND(AVG(quantity),2) AS units_per_transaction 
FROM lulu_dubai_sales 
WHERE year_sales=2024 AND store_branch LIKE 'Festival City';
/*
2.03
*/

SELECT * FROM lulu_dubai_sales;