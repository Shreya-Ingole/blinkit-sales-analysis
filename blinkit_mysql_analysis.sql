use blinkit_sales_database;
select * from blinkit;
select count(*) from blinkit;

ALTER TABLE blinkit
CHANGE `ï»¿Item_Fat_Content` Item_Fat_Content text;

UPDATE blinkit
SET Item_Fat_Content =
	CASE
		WHEN Item_Fat_Content = 'LF' THEN 'Low Fat'
		WHEN Item_Fat_Content = 'reg' THEN 'Regular'
		WHEN Item_Fat_Content = 'low fat' THEN 'Low Fat'
        ELSE Item_Fat_Content
	END
WHERE `Item_Fat_Content` IN ('LF', 'reg', 'low fat');

-- SET SQL_SAFE_UPDATES = 0;

SHOW COLUMNS FROM blinkit;

select distinct Item_Fat_Content from blinkit;

-- 1.KPI's
-- Total sales
SELECT CAST(SUM(Sales) / 1000000 AS DECIMAL(10,2)) AS Total_Sales_Millions
FROM blinkit
WHERE Outlet_Establishment_Year = 2022;

-- Avg Sales
SELECT CAST(AVG(Sales) AS DECIMAL(10,1)) AS Avg_Sales
FROM blinkit
WHERE Outlet_Establishment_Year = 2022;

-- No. of Items
SELECT COUNT(*) AS No_Of_Items
FROM blinkit
WHERE Outlet_Establishment_Year = 2022;

-- Avg Rating
SELECT CAST(AVG(Rating) AS DECIMAL(10,1)) AS Avg_Rating
FROM blinkit;

-- 2.Total Sales by Fat Content
SELECT Item_Fat_Content, CAST(SUM(Sales) AS DECIMAL(10,2)) AS Total_Sales
FROM blinkit
GROUP BY Item_Fat_Content;

SELECT 
    Item_Fat_Content,
    CAST(SUM(Sales) / 1000 AS DECIMAL(10,2)) AS Total_Sales_Thousands,
    CAST(AVG(Sales) AS DECIMAL(10,1)) AS Avg_Sales,
    COUNT(*) AS No_Of_Items,
    CAST(AVG(Rating) AS DECIMAL(10,2)) AS Avg_Rating
FROM blinkit
GROUP BY Item_Fat_Content
ORDER BY Total_Sales_Thousands DESC;

-- 3.Total Sales by Item Type
SELECT Item_Type, CAST(SUM(Sales) AS DECIMAL(10,2)) AS Total_Sales
FROM blinkit
GROUP BY Item_Type
ORDER BY Total_Sales DESC;

SELECT 
    Item_Type,
    CAST(SUM(Sales) AS DECIMAL(10,2)) AS Total_Sales,
    CAST(AVG(Sales) AS DECIMAL(10,1)) AS Avg_Sales,
    COUNT(*) AS No_Of_Items,
    CAST(AVG(Rating) AS DECIMAL(10,2)) AS Avg_Rating
FROM blinkit
GROUP BY Item_Type
ORDER BY Total_Sales DESC;

SELECT 
    Item_Type,
    CAST(SUM(Sales) AS DECIMAL(10,2)) AS Total_Sales,
    CAST(AVG(Sales) AS DECIMAL(10,1)) AS Avg_Sales,
    COUNT(*) AS No_Of_Items,
    CAST(AVG(Rating) AS DECIMAL(10,2)) AS Avg_Rating
FROM blinkit

GROUP BY Item_Type
ORDER BY Total_Sales DESC
LIMIT 5;

-- 4.Fat Content by Outlet for Total Sales
SELECT 
    Outlet_Location_Type,
    CAST(SUM(CASE WHEN Item_Fat_Content = 'Low Fat' THEN Sales ELSE 0 END) AS DECIMAL(10,2)) AS Low_Fat,
    CAST(SUM(CASE WHEN Item_Fat_Content = 'Regular' THEN Sales ELSE 0 END) AS DECIMAL(10,2)) AS Regular
FROM blinkit
GROUP BY Outlet_Location_Type
ORDER BY Outlet_Location_Type;

SELECT 
    Outlet_Location_Type,
    Item_Fat_Content,
    CAST(AVG(Sales) AS DECIMAL(10,1)) AS Avg_Sales,
    COUNT(*) AS No_Of_Items,
    CAST(SUM(Sales) AS DECIMAL(10,2)) AS Total_Sales,
    CAST(AVG(Rating) AS DECIMAL(10,2)) AS Avg_Rating
FROM blinkit
GROUP BY Outlet_Location_Type, Item_Fat_Content
ORDER BY Total_Sales ASC;

-- 5.Total Sales by Outlet Establishment
SELECT 
    Outlet_Establishment_Year,
    CAST(SUM(Sales) AS DECIMAL(10,2)) AS Total_Sales
FROM blinkit
GROUP BY Outlet_Establishment_Year
ORDER BY Outlet_Establishment_Year;

SELECT 
    Outlet_Establishment_Year,
    CAST(SUM(Sales) AS DECIMAL(10,2)) AS Total_Sales,
    CAST(SUM(Sales) AS DECIMAL(10,1)) AS Avg_Sales,
    COUNT(*) AS No_of_Items,
    CAST(AVG(Rating) AS DECIMAL(10,2)) AS Avg_Rating
FROM blinkit
GROUP BY Outlet_Establishment_Year
ORDER BY Outlet_Establishment_Year ASC;

SELECT 
    Outlet_Establishment_Year,
    CAST(SUM(Sales) AS DECIMAL(10,2)) AS Total_Sales,
    CAST(AVG(Sales) AS DECIMAL(10,1)) AS Avg_Sales,
    COUNT(*) AS No_of_Items,
    CAST(AVG(Rating) AS DECIMAL(10,2)) AS Avg_Rating
FROM blinkit
GROUP BY Outlet_Establishment_Year
ORDER BY Total_Sales DESC;

-- 6.Percentage of Sales by Outlet Size
SELECT
	Outlet_Size,
	CAST(SUM(Sales) AS DECIMAL (10,2)) AS Total_Sales,
	CAST(SUM(Sales)*100.0/SUM(SUM(Sales)) OVER() AS DECIMAL(10,2)) AS Sales_Percentage
FROM blinkit
GROUP BY Outlet_Size
ORDER BY Total_Sales DESC;

-- 7. Sales by Outlet Location
SELECT 
    Outlet_Location_Type,
    CAST(SUM(Sales) AS DECIMAL(10,2)) AS Total_Sales
FROM blinkit
GROUP BY Outlet_Location_Type
ORDER BY Total_Sales DESC;

SELECT 
    Outlet_Location_Type,
    CAST(SUM(Sales) AS DECIMAL(10,2)) AS Total_Sales,
	CAST(SUM(Sales)*100.0/SUM(SUM(Sales)) OVER() AS DECIMAL(10,2)) AS Sales_Percentage,
    CAST(AVG(Sales) AS DECIMAL(10,1)) AS Avg_Sales,
    COUNT(*) AS No_of_Items,
    CAST(AVG(Rating) AS DECIMAL(10,2)) AS Avg_Rating
FROM blinkit
WHERE Outlet_Establishment_Year=2022
GROUP BY Outlet_Location_Type
ORDER BY Total_Sales DESC;

-- 8. All Metrics by Outlet Type
SELECT 
    Outlet_Type,
    CAST(SUM(Sales) AS DECIMAL(10,2)) AS Total_Sales,
    CAST(AVG(Sales) AS DECIMAL(10,1)) AS Avg_Sales,
    COUNT(*) AS No_of_Items,
    CAST(AVG(Rating) AS DECIMAL(10,1)) AS Avg_Rating
FROM blinkit
GROUP BY Outlet_Type
ORDER BY Total_Sales DESC;

SELECT 
    Outlet_Type,
    CAST(SUM(Sales) AS DECIMAL(10,2)) AS Total_Sales,
	CAST(SUM(Sales)*100.0/SUM(SUM(Sales)) OVER() AS DECIMAL(10,2)) AS Sales_Percentage,
    CAST(AVG(Sales) AS DECIMAL(10,1)) AS Avg_Sales,
    COUNT(*) AS No_of_Items,
    CAST(AVG(Rating) AS DECIMAL(10,2)) AS Avg_Rating
FROM blinkit
GROUP BY Outlet_Type
ORDER BY Total_Sales DESC;



