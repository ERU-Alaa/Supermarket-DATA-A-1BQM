select * from [Supermarket Sales 2]
SELECT 
    SUM(Unit_price * Quantity) AS Total_Revenue
FROM 
   [Supermarket Sales 2]
select 
     Gender, 
     count(*) as Total_transactions
from 
     [Supermarket Sales 2]
group by 
        Gender;

SELECT 
    Payment, 
    COUNT(*) AS Payment_type
FROM 
    [Supermarket Sales 2]
GROUP BY 
    Payment;

SELECT 
    Product_line, 
    COUNT(*) AS Product_type
FROM 
    [Supermarket Sales 2]
GROUP BY 
    Product_line
ORDER BY 
    Product_type DESC;

SELECT 
    Product_line, 
    SUM(CASE WHEN Gender = 'Male' THEN 1 ELSE 0 END) AS Male,
    SUM(CASE WHEN Gender = 'Female' THEN 1 ELSE 0 END) AS Female
FROM 
    [Supermarket Sales 2]
GROUP BY 
    Product_line
ORDER BY 
    Product_line;

SELECT 
    Payment, 
    SUM(CASE WHEN Gender = 'Male' THEN 1 ELSE 0 END) AS Male,
    SUM(CASE WHEN Gender = 'Female' THEN 1 ELSE 0 END) AS Female
FROM 
    [Supermarket Sales 2]
GROUP BY 
    Payment;

SELECT 
    Product_line, 
    SUM(Unit_price * Quantity) AS Total_Income
FROM 
    [Supermarket Sales 2]
GROUP BY 
    Product_line
ORDER BY 
    Total_Income DESC;

SELECT 
    Gender, 
    SUM(Unit_price * Quantity) AS Total_Spent
FROM 
    [Supermarket Sales 2]
GROUP BY 
    Gender
ORDER BY 
    Total_Spent DESC;

SELECT 
    AVG(Unit_price) AS Avg_Unit_Price, 
    AVG(Quantity) AS Avg_Quantity, 
    AVG(Rating) AS Avg_Rating 
FROM [Supermarket Sales 2];

SELECT 
    AVG([Unit_price] * Quantity) AS Avg_Transaction_Value 
FROM [Supermarket Sales 2];

SELECT Gender, AVG(Quantity) AS Avg_Quantity 
FROM [Supermarket Sales 2] 
GROUP BY Gender;

SELECT 
    AVG([Unit_price] * Quantity) AS Avg_Transaction_Value 
FROM [Supermarket Sales 2];

SELECT Branch, AVG(Rating) AS Avg_Rating 
FROM [Supermarket Sales 2] 
GROUP BY Branch;

SELECT Gender, AVG(Quantity) AS Avg_Quantity 
FROM [Supermarket Sales 2] 
GROUP BY Gender;

SELECT Product_line, AVG(Unit_price) AS Avg_Unit_Price 
FROM [Supermarket Sales 2] 
GROUP BY Product_line;

SELECT [Customer_type], AVG([Unit_price] * Quantity) AS Avg_Total_Spend 
FROM [Supermarket Sales 2] 
GROUP BY [Customer_type];

SELECT Payment, AVG([Unit_price] * Quantity) AS Avg_Transaction_Value 
FROM [Supermarket Sales 2] 
GROUP BY Payment;

SELECT 
    MONTH(Date) AS Month_Number, 
    SUM([Unit_price] * Quantity) AS Total_Income
FROM 
    [Supermarket Sales 2]
GROUP BY 
    MONTH(Date)
ORDER BY 
    Total_Income DESC;

SELECT 
    Branch, 
    SUM(CASE WHEN Gender = 'Male' THEN 1 ELSE 0 END) AS Male,
    SUM(CASE WHEN Gender = 'Female' THEN 1 ELSE 0 END) AS Female
FROM 
    [Supermarket Sales 2]
GROUP BY 
    Branch;