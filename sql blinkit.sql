select *
from blinkit_data;

select Cast(Sum(Sales)/1000000 As Decimal(10,2)) As Total_Sales_Millions
from blinkit_data
where `Outlet Establishment Year` =2022;

Select Cast(AVG(Sales) AS Decimal (10,0)) AS Avg_Sales from blinkit_data
where `Outlet Establishment Year` =2022;

select count(*) as NO_OF_Items from blinkit_data
where `Outlet Establishment Year` =2022;

Select Cast(AVG(Rating) AS Decimal (10,2)) AS Avg_Sales from blinkit_data;

#total sales by fat content
Select Item_Fat_content ,
Cast(Sum(Sales) As Decimal(10,2)) AS Total_Sales,
cast(sum(sales) As Decimal(10,1)) As Avg_Sales,
count(*) As No_of_Items,
cast(Avg(Rating) As Decimal(10,2)) As Avg_Rating
from blinkit_data
Group by Item_Fat_Content
Order By Total_Sales Desc ;

#Total sales by Item Type
SELECT `Item Type`,
       CAST(SUM(Sales) AS DECIMAL(10,2)) AS Total_Sales,
       CAST(AVG(Sales) AS DECIMAL(10,1)) AS Avg_Sales,
       COUNT(*) AS No_of_Items,
       CAST(AVG(Rating) AS DECIMAL(10,2)) AS Avg_Rating
FROM blinkit_data
GROUP BY `Item Type`
ORDER BY Total_Sales ASC
LIMIT 5;

#Outlet location
SELECT `Outlet Location Type`, 
       Item_Fat_Content,
       CAST(SUM(Sales) AS DECIMAL(10,2)) AS Total_Sales,
       CAST(AVG(Sales) AS DECIMAL(10,1)) AS Avg_Sales,
       COUNT(*) AS No_of_Items,
       CAST(AVG(Rating) AS DECIMAL(10,2)) AS Avg_Rating
FROM blinkit_data
GROUP BY `Item Type`
ORDER BY Total_Sales ASC
LIMIT 5;



