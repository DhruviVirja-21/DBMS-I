USE Bsc_Honers_520;

CREATE TABLE SALES_DATA(
Region VARCHAR(30),
PDT VARCHAR(20),
Sales_Amount DECIMAL(5,1),
Year DECIMAL(4,0));



INSERT INTO SALES_DATA VALUES
('North America', 'Watch', 1500, 2023), 
('Europe', 'Mobile', 1200, 2023), 
('Asia', 'Watch', 1800, 2023), 
('North America', 'TV', 900, 2024), 
('Europe', 'Watch', 2000, 2024), 
('Asia', 'Mobile', 1000, 2024), 
('North America', 'Mobile', 1600, 2023), 
('Europe', 'TV', 1500, 2023), 
('Asia', 'TV', 1100, 2024), 
('North America', 'Watch', 1700, 2024); 

--Part – A: 

--1. Display Total Sales Amount by Region. 

SELECT Region,SUM(Sales_Amount) AS TotalSales
FROM SALES_DATA
GROUP BY Region;

--2. Display Average Sales Amount by Product 

SELECT PDT,AVG(Sales_Amount) AS Sales_Amount
FROM SALES_DATA
GROUP BY PDT;

--3. Display Maximum Sales Amount by Year 

SELECT YEAR,MAX(Sales_Amount) AS Sales_Amount
FROM SALES_DATA
GROUP BY YEAR;

--4. Display Minimum Sales Amount by Region and Year 

SELECT Region,YEAR,MAX(Sales_Amount) AS Sales_Amount
FROM SALES_DATA
GROUP BY Region,YEAR;

--5. Count of Products Sold by Region 

SELECT Region,COUNT(PDT)  
FROM SALES_DATA
GROUP BY Region;

--6. Display Sales Amount by Year and Product 

SELECT YEAR,PDT,SUM(Sales_Amount)
FROM SALES_DATA
GROUP BY YEAR,PDT

--7. Display Regions with Total Sales Greater Than 5000

SELECT Region,SUM(Sales_Amount)
FROM SALES_DATA
GROUP BY Region
HAVING SUM(Sales_Amount)>5000;

--8. Display Products with Average Sales Less Than 10000

SELECT PDT,AVG(Sales_Amount)
FROM SALES_DATA
GROUP BY PDT
HAVING AVG(Sales_Amount)<1000; 

--9. Display Years with Maximum Sales Exceeding 500

SELECT YEAR,MAX(Sales_Amount)
FROM SALES_DATA
GROUP BY YEAR
HAVING MAX(Sales_Amount)>500;

--10. Display Regions with at Least 3 Distinct Products Sold.

SELECT Region,COUNT(DISTINCT PDT)
FROM SALES_DATA
GROUP BY Region
HAVING COUNT(DISTINCT PDT)>=3;

--11. Display Years with Minimum Sales Less Than 1000

SELECT YEAR,MIN(Sales_Amount) AS MIN_AMOUNT
FROM SALES_DATA
GROUP BY YEAR
HAVING MIN(Sales_Amount)<1000;

--12. Display Total Sales Amount by Region for Year 2023, Sorted by Total Amount

SELECT Region,SUM(Sales_Amount) AS SUM_AMOUNT
FROM SALES_DATA
WHERE Year='2023'
GROUP BY Region
ORDER BY SUM(Sales_Amount);

--13. Find the Region Where 'Mobile' Had the Lowest Total Sales Across All Years.

SELECT TOP 1 YEAR,SUM(Sales_Amount) AS SUM_AMOUNT
FROM SALES_DATA
WHERE PDT='Mobile'
GROUP BY Year,Region
ORDER BY SUM_AMOUNT 

--14. Find the Product with the Highest Sales Across All Regions in 2023.

SELECT TOP 1 PDT,SUM(Sales_Amount) AS MAX_Sales_Amount
FROM SALES_DATA
WHERE Year='2023'
GROUP BY PDT
ORDER BY MAX_Sales_Amount DESC;

--15. Find Regions Where 'TV' Sales in 2023 Were Greater Than 1000.

SELECT Region,SUM(Sales_Amount) AS Sales_Amount
FROM SALES_DATA
WHERE PDT='TV' AND Year='2023'
GROUP BY Region
HAVING SUM(Sales_Amount)>1000;

----------------------------------------------------------------------------------------Part – B:----------------------------------------------
--1. Display Count of Orders by Year and Region, Sorted by Year and Region

SELECT COUNT(PDT),YEAR,Region 
FROM SALES_DATA
GROUP BY Year,Region
ORDER BY Year,Region

--2. Display Regions with Maximum Sales Amount Exceeding 1000 in Any Year, Sorted by Region

SELECT Region,MAX(Sales_Amount)
FROM SALES_DATA
GROUP BY Region
HAVING MAX(Sales_Amount)>1000
ORDER BY Region;

--3. Display Years with Total Sales Amount Less Than 10000, Sorted by Year Descending

SELECT YEAR,SUM(Sales_Amount)
FROM SALES_DATA
GROUP BY YEAR
HAVING SUM(Sales_Amount)<10000
ORDER BY Year desc;

--4. Display Top 3 Regions by Total Sales Amount in Year 2024

SELECT TOP 3 Region,SUM(Sales_Amount)
FROM SALES_DATA
WHERE Year='2024'
GROUP BY Region;

--5. Find the Year with the Lowest Total Sales Across All Regions.

SELECT TOP 1 YEAR,SUM(Sales_Amount) 
FROM SALES_DATA
GROUP BY Year
ORDER BY SUM(Sales_Amount);

-------------------------------------------------------------------------------Part – C:-------------------------------------------------------

--1. Display Products with Average Sales Amount Between 1000 and 2000, Ordered by Product Name

SELECT PDT,AVG(Sales_Amount) 
FROM SALES_DATA
GROUP BY PDT
HAVING AVG(Sales_Amount) BETWEEN 1000 AND 2000
ORDER BY PDT;

--2. Display Years with More Than 1 Orders from Each Region

SELECT YEAR,Region,COUNT(PDT)
FROM SALES_DATA
GROUP BY YEAR,Region
HAVING COUNT(PDT)>1;

--3. Display Regions with Average Sales Amount Above 1500 in Year 2023 sort by amount in descending.

SELECT Region,AVG(Sales_Amount) 
FROM SALES_DATA
WHERE Year='2023'
GROUP BY Region
HAVING AVG(Sales_Amount)>1500
ORDER BY AVG(Sales_Amount)  DESC;

--4. Find out region wise duplicate product.

SELECT Region, PDT, COUNT(*) AS Count
FROM SALES_DATA
GROUP BY Region, PDT
HAVING COUNT(*) > 1;

--5. Find out year wise duplicate product.

SELECT YEAR, PDT, COUNT(*) AS Count
FROM SALES_DATA
GROUP BY YEAR, PDT
HAVING COUNT(*) > 1;