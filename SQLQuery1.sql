select * from blinkit_grocery_data;

update blinkit_grocery_data
set Item_Fat_Content = 
case
When Item_Fat_Content in ('LF','low fat') then 'Low Fat'
when Item_Fat_Content = 'reg' then 'Regular'
else Item_Fat_Content
end;

select distinct(Item_Fat_Content) from blinkit_grocery_data;

-- total sales
select concat(cast(sum(Total_Sales)/1000000 as decimal(10,2)),'M') 
as Total_Sales from blinkit_grocery_data;

--Average of Total sales
SELECT CAST(AVG(Total_sales),AS DECIMAL(10,2)) AS Avg_Sales FROM blinkit_grocery_data;

-- Count of item
SELECT COUNT(*) AS No_of_Item FROM blinkit_grocery_data;

-- Total Sales of Low Fat
SELECT CONCAT(CAST(SUM(Total_Sales)/1000000 AS DECIMAL(10,2)),'M') AS TotalSales_by_LowFat
FROM blinkit_grocery_data
WHERE Item_Fat_Content = 'Low Fat';

-- count of item based on establishment year
SELECT COUNT(*) AS No_of_Item FROM blinkit_grocery_data
WHERE Outlet_Establishment_Year = 2022;

--Average rating
SELECT CAST(AVG(Rating) AS DECIMAL(10,2)) AS
Avg_Rating FROM blinkit_grocery_data;

--Total sales ,Average Sales, Number of Items, Average Rating by 
--Fat Content in which establishment year
SELECT Item_Fat_Content, 
CONCAT(CAST(SUM(Total_Sales)/1000000 AS DECIMAL(10,2)),'M') As Total_Sales,
CAST(AVG(Total_Sales) AS DECIMAL(10,1)) AS Avg_Sales,
COUNT(*) AS No_of_Item,
CAST(AVG(Rating) AS DECIMAL(10,2)) AS Avg_Rating
FROM blinkit_grocery_data
--WHERE Outlet_Establishment_Year = 2022
GROUP BY Item_Fat_Content;

-- Based on item type
SELECT Item_Type, 
CONCAT(CAST(SUM(Total_Sales)/1000000 AS DECIMAL(10,2)),'M') As Total_Sales,
CAST(AVG(Total_Sales) AS DECIMAL(10,1)) AS Avg_Sales,
COUNT(*) AS No_of_Item,
CAST(AVG(Rating) AS DECIMAL(10,2)) AS Avg_Rating
FROM blinkit_grocery_data
--WHERE Outlet_Establishment_Year = 2022
GROUP BY Item_Type;

-- Based on Outlet Location and Fat content

SELECT Outlet_Location_Type, Item_Fat_Content, 
CONCAT(CAST(SUM(Total_Sales)/1000000 AS DECIMAL(10,2)),'M') As Total_Sales,
CAST(AVG(Total_Sales) AS DECIMAL(10,1)) AS Avg_Sales,
COUNT(*) AS No_of_Item,
CAST(AVG(Rating) AS DECIMAL(10,2)) AS Avg_Rating
FROM blinkit_grocery_data
GROUP BY Outlet_Location_Type, Item_Fat_Content;

-- IN ADVANCED QUERY
SELECT Outlet_Location_Type, 
       ISNULL([Low Fat], 0) AS Low_Fat, 
       ISNULL([Regular], 0) AS Regular
FROM 
(
    SELECT Outlet_Location_Type, Item_Fat_Content, 
           CAST(SUM(Total_Sales) AS DECIMAL(10,2)) AS Total_Sales
    FROM blinkit_grocery_data
    GROUP BY Outlet_Location_Type, Item_Fat_Content
) AS SourceTable
PIVOT 
(
    SUM(Total_Sales) 
    FOR Item_Fat_Content IN ([Low Fat], [Regular])
) AS PivotTable
ORDER BY Outlet_Location_Type;

-- BY Outlet year

SELECT Outlet_Establishment_Year,  
CAST(SUM(Total_Sales) AS DECIMAL(10,2)) AS Total_Sales,
CAST(AVG(Total_Sales) AS DECIMAL(10,1)) AS Avg_Sales,
COUNT(*) AS No_of_Item,
CAST(AVG(Rating) AS DECIMAL(10,2)) AS Avg_Rating
FROM blinkit_grocery_data
GROUP BY Outlet_Establishment_Year
ORDER BY Outlet_Establishment_Year;

-- Sales Percentage by Outlet size
SELECT 
      Outlet_Size ,
      CAST(SUM(Total_Sales) AS DECIMAL(10,2)) AS Total_Sales,
      CONCAT(CAST((SUM(Total_Sales) *100.0 / SUM(SUM(Total_Sales)) OVER()) AS DECIMAL(10,2)) ,'%')AS Sales_Percent
FROM blinkit_grocery_data
GROUP BY Outlet_Size
ORDER BY Outlet_Size

-- Sales by ouutlet location

SELECT Outlet_Location_Type, 
CAST(SUM(Total_Sales) AS DECIMAL(10,2)) As Total_Sales,
CAST(AVG(Total_Sales) AS DECIMAL(10,1)) AS Avg_Sales,
COUNT(*) AS No_of_Item,
CAST(AVG(Rating) AS DECIMAL(10,2)) AS Avg_Rating
FROM blinkit_grocery_data
GROUP BY Outlet_Location_Type
ORDER BY Total_Sales DESC;

-- Outlet Type
SELECT Outlet_Type, 
CAST(SUM(Total_Sales) AS DECIMAL(10,2)) As Total_Sales,
CAST(AVG(Total_Sales) AS DECIMAL(10,1)) AS Avg_Sales,
COUNT(*) AS No_of_Item,
CAST(AVG(Rating) AS DECIMAL(10,2)) AS Avg_Rating
FROM blinkit_grocery_data
GROUP BY Outlet_Type
ORDER BY Total_Sales DESC;










