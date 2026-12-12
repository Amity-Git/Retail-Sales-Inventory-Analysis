USE fmcg_sales_analysis;

SELECT
SUM(CAST(REGEXP_REPLACE(Sales_Revenue_NGN, '[^0-9.]', '') AS DECIMAL(15,2))) AS Total_Revenue
FROM Sales;
SELECT SUM(Quantity) AS Total_Quantity_Sold
FROM Sales;
SELECT COUNT(*) AS Total_Transactions
FROM Sales;

DESCRIBE Products;
SELECT
    s.Product_ID,
    p.Product
FROM Sales s
JOIN Products p
    ON s.Product_ID = p.Product_ID
LIMIT 10;

SELECT Sales.Product_ID, Products.Product
FROM Sales
INNER JOIN Products
ON Sales.Product_ID = Products.Product_ID
LIMIT 10;


describe products;
ALTER TABLE Products
RENAME COLUMN ï»¿Product_ID TO Product_ID;
SELECT s.Product_ID, p.Product_Name
FROM Sales s
JOIN Products p
  ON s.Product_ID = p.Product_ID
LIMIT 10
SELECT
    Products.Product,
    SUM(
        CAST(
            REGEXP_REPLACE(Sales.Sales_Revenue_NGN, '[^0-9.]', '')
            AS DECIMAL(15,2)
        )
    ) AS Total_Revenue
FROM Sales
JOIN Products
ON Sales.Product_ID = Products.Product_ID
GROUP BY Products.Product
ORDER BY Total_Revenue DESC;
SELECT
    Products.Product_Name,
    SUM(
        CAST(
            REGEXP_REPLACE(Sales.Sales_Revenue_NGN, '[^0-9.]', '')
            AS DECIMAL(15,2)
        )
    ) AS Total_Revenue
FROM Sales
JOIN Products
    ON Sales.Product_ID = Products.Product_ID
GROUP BY Products.Product_Name
ORDER BY Total_Revenue DESC;
SELECT
    Customers.Type,
    SUM(
        CAST(
            REGEXP_REPLACE(Sales.Sales_Revenue_NGN, '[^0-9.]', '')
            AS DECIMAL(15,2)
        )
    ) AS Total_Revenue
FROM Sales
JOIN Customers
ON Sales.Customer_ID = Customers.Customer_ID
GROUP BY Customers.Type
ORDER BY Total_Revenue DESC;
describe customers;
ALTER TABLE Customers
RENAME COLUMN ï»¿Customer_ID TO Customer_ID;

SELECT
    Customers.Customer_Type,
    SUM(
        CAST(
            REGEXP_REPLACE(Sales.Sales_Revenue_NGN, '[^0-9.]', '')
            AS DECIMAL(15,2)
        )
    ) AS Total_Revenue
FROM Sales
JOIN Customers
    ON Sales.Customer_ID = Customers.Customer_ID
GROUP BY Customers.Customer_Type
ORDER BY Total_Revenue DESC;
SELECT
    Customers.Region,
    SUM(
        CAST(
            REGEXP_REPLACE(Sales.Sales_Revenue_NGN, '[^0-9.]', '')
            AS DECIMAL(15,2)
        )
    ) AS Total_Revenue
FROM Sales
JOIN Customers
    ON Sales.Customer_ID = Customers.Customer_ID
GROUP BY Customers.Region
ORDER BY Total_Revenue DESC;
describe customers;
SELECT
    Customers.City,
    SUM(
        CAST(
            REGEXP_REPLACE(Sales.Sales_Revenue_NGN, '[^0-9.]', '')
            AS DECIMAL(15,2)
        )
    ) AS Total_Revenue
FROM Sales
JOIN Customers
    ON Sales.Customer_ID = Customers.Customer_ID
GROUP BY Customers.City
ORDER BY Total_Revenue DESC;
describe customers;
SELECT
    Customers.Your_Column,
    SUM(
        CAST(
            REGEXP_REPLACE(Sales.Sales_Revenue_NGN, '[^0-9.]', '')
            AS DECIMAL(15,2)
        )
    ) AS Total_Revenue
FROM Sales
JOIN Customers
    ON Sales.Customer_ID = Customers.Customer_ID
GROUP BY Customers.Your_Column
ORDER BY Total_Revenue DESC;
SELECT
    Customers.State,
    SUM(
        CAST(
            REGEXP_REPLACE(Sales.Sales_Revenue_NGN, '[^0-9.]', '')
            AS DECIMAL(15,2)
        )
    ) AS Total_Revenue
FROM Sales
JOIN Customers
    ON Sales.Customer_ID = Customers.Customer_ID
GROUP BY Customers.State
ORDER BY Total_Revenue DESC;
describe customers;
SELECT
    Customers.Location,
    SUM(
        CAST(
            REGEXP_REPLACE(Sales.Sales_Revenue_NGN, '[^0-9.]', '')
            AS DECIMAL(15,2)
        )
    ) AS Total_Revenue
FROM Sales
JOIN Customers
    ON Sales.Customer_ID = Customers.Customer_ID
GROUP BY Customers.Location
ORDER BY Total_Revenue DESC;
SELECT
    DATE_FORMAT(STR_TO_DATE(Date, '%Y-%m-%d'), '%M %Y') AS Sales_Month,
    SUM(
        CAST(
            REGEXP_REPLACE(Sales_Revenue_NGN, '[^0-9.]', '')
            AS DECIMAL(15,2)
        )
    ) AS Total_Revenue
FROM Sales
GROUP BY YEAR(STR_TO_DATE(Date, '%Y-%m-%d')),
         MONTH(STR_TO_DATE(Date, '%Y-%m-%d')),
         Sales_Month
ORDER BY YEAR(STR_TO_DATE(Date, '%Y-%m-%d')),
         MONTH(STR_TO_DATE(Date, '%Y-%m-%d'));
         SELECT Date
FROM Sales
LIMIT 5
SELECT
    DATE_FORMAT(Date, '%M %Y') AS Sales_Month,
    SUM(
        CAST(
            REGEXP_REPLACE(Sales_Revenue_NGN, '[^0-9.]', '')
            AS DECIMAL(15,2)
        )
    ) AS Total_Revenue
FROM Sales
GROUP BY DATE_FORMAT(Date, '%Y-%m')
ORDER BY DATE_FORMAT(Date, '%Y-%m');
SELECT Date
FROM Sales
LIMIT 5;
SELECT
    DATE_FORMAT(STR_TO_DATE(Date, '%W, %e %M %Y'), '%Y-%m') AS Sales_Month,
    SUM(
        CAST(
            REGEXP_REPLACE(Sales_Revenue_NGN, '[^0-9.]', '')
            AS DECIMAL(15,2)
        )
    ) AS Total_Revenue
FROM Sales
GROUP BY Sales_Month
ORDER BY Sales_Month;
Select *
from Inventory
SELECT
    Product_ID,
    Closing_Stock_Units,
    Reorder_Level_Units,
    Stock_Status,
    Stock_Coverage_Status
FROM Inventory
ORDER BY Closing_Stock_Units ASC;
SELECT
    Product_ID,
    Closing_Stock_Units,
    Reorder_Level_Units,
    Stock_Status,
    Stock_Coverage_Status
FROM Inventory
ORDER BY Closing_Stock_Units ASC;
ALTER TABLE Inventory
RENAME COLUMN ï»¿Product_ID TO Product_ID;
SELECT
    Products.Product_Name,
    CAST(Inventory.Closing_Stock_Units AS SIGNED) AS Closing_Stock,
    CAST(Inventory.Reorder_Level_Units AS SIGNED) AS Reorder_Level,
    Inventory.Stock_Status
FROM Inventory
JOIN Products
    ON Inventory.Product_ID = Products.Product_ID
WHERE CAST(Inventory.Closing_Stock_Units AS SIGNED)
    <= CAST(Inventory.Reorder_Level_Units AS SIGNED)
ORDER BY Closing_Stock ASC;
SELECT
    Products.Product_Name,
    CAST(Inventory.Closing_Stock_Units AS SIGNED) AS Closing_Stock,
    CAST(Inventory.Reorder_Level_Units AS SIGNED) AS Reorder_Level,
    CAST(Inventory.Reorder_Level_Units AS SIGNED)
        - CAST(Inventory.Closing_Stock_Units AS SIGNED) AS Min_Restock_Qty,
    CAST(Inventory.Units_Sold AS SIGNED) AS Units_Sold,
    Inventory.Stock_Status
FROM Inventory
JOIN Products
    ON Inventory.Product_ID = Products.Product_ID
WHERE CAST(Inventory.Closing_Stock_Units AS SIGNED)
    <= CAST(Inventory.Reorder_Level_Units AS SIGNED)
ORDER BY Min_Restock_Qty DESC;
SELECT
    RANK() OVER (ORDER BY CAST(Inventory.Units_Sold AS SIGNED) DESC) AS Sales_Rank,
    Products.Product_Name,
    CAST(Inventory.Units_Sold AS SIGNED) AS Units_Sold,
    ROUND(100 * CAST(Inventory.Units_Sold AS SIGNED)
        / SUM(CAST(Inventory.Units_Sold AS SIGNED)) OVER (), 1) AS Pct_of_Units
FROM Inventory
JOIN Products
    ON Inventory.Product_ID = Products.Product_ID
ORDER BY Sales_Rank;
SELECT
    Customers.Type,
    SUM(Sales.Quantity) AS Total_Units_Sold,
    COUNT(*) AS Total_Transactions
FROM Sales
JOIN Customers
    ON Sales.Customer_ID = Customers.Customer_ID
GROUP BY Customers.Type
ORDER BY Total_Units_Sold DESC;
DESCRIBE sales;
SELECT
    Customers.Customer_Type,
    SUM(Sales.Quantity) AS Total_Units_Sold,
    COUNT(*) AS Number_of_Orders,
    ROUND(SUM(Sales.Quantity) / COUNT(*), 1) AS Avg_Units_per_Order,
    SUM(
        CAST(
            REGEXP_REPLACE(Sales.Sales_Revenue_NGN, '[^0-9.]', '')
            AS DECIMAL(15,2)
        )
    ) AS Total_Revenue
FROM Sales
JOIN Customers
    ON Sales.Customer_ID = Customers.Customer_ID
GROUP BY Customers.Customer_Type
ORDER BY Total_Units_Sold DESC;
SELECT
    Products.Product_Name,
    SUM(Sales.Quantity) AS Total_Units,
    SUM(
        CAST(
            REGEXP_REPLACE(Sales.Sales_Revenue_NGN, '[^0-9.]', '')
            AS DECIMAL(15,2)
        )
    ) AS Total_Revenue,
    ROUND(
        SUM(CAST(REGEXP_REPLACE(Sales.Sales_Revenue_NGN, '[^0-9.]', '') AS DECIMAL(15,2)))
        / SUM(Sales.Quantity), 2
    ) AS Revenue_per_Unit,
    RANK() OVER (ORDER BY SUM(CAST(REGEXP_REPLACE(Sales.Sales_Revenue_NGN, '[^0-9.]', '') AS DECIMAL(15,2))) DESC) AS Revenue_Rank,
    RANK() OVER (ORDER BY SUM(Sales.Quantity) DESC) AS Units_Rank
FROM Sales
JOIN Products
    ON Sales.Product_ID = Products.Product_ID
GROUP BY Products.Product_Name
ORDER BY Total_Revenue DESC;
SELECT
    Customers.Location,
    Products.Product_Name,
    SUM(Sales.Quantity) AS Total_Units,
    SUM(
        CAST(
            REGEXP_REPLACE(Sales.Sales_Revenue_NGN, '[^0-9.]', '')
            AS DECIMAL(15,2)
        )
    ) AS Total_Revenue,
    RANK() OVER (
        PARTITION BY Customers.Location
        ORDER BY SUM(Sales.Quantity) DESC
    ) AS Rank_in_Location
FROM Sales
JOIN Customers
    ON Sales.Customer_ID = Customers.Customer_ID
JOIN Products
    ON Sales.Product_ID = Products.Product_ID
GROUP BY Customers.Location, Products.Product_Name
ORDER BY Customers.Location, Rank_in_Location;
SELECT
    COALESCE(DATE_FORMAT(STR_TO_DATE(Date, '%W, %e %M %Y'), '%Y-%m'), 'UNRECOGNISED') AS Sales_Month,
    COUNT(*) AS Row_Count
FROM Sales
GROUP BY Sales_Month
ORDER BY Sales_Month;
SELECT
    MIN(STR_TO_DATE(Date, '%W, %e %M %Y')) AS First_Sale_Date,
    MAX(STR_TO_DATE(Date, '%W, %e %M %Y')) AS Last_Sale_Date,
    COUNT(*) AS Total_Records,
    SUM(
        STR_TO_DATE(Date, '%W, %e %M %Y') IS NULL
    ) AS Invalid_Date_Records
FROM Sales;
SELECT
    DATE_FORMAT(STR_TO_DATE(Date, '%W, %e %M %Y'), '%Y-%m') AS Sales_Month,
    COUNT(*) AS Records,
    SUM(Quantity) AS Total_Units,
    SUM(
        CAST(
            REGEXP_REPLACE(Sales_Revenue_NGN, '[^0-9.]', '')
            AS DECIMAL(15,2)
        )
    ) AS Total_Revenue
FROM Sales
WHERE STR_TO_DATE(Date, '%W, %e %M %Y') >= '2026-06-01'
  AND STR_TO_DATE(Date, '%W, %e %M %Y') <  '2026-07-01'
GROUP BY Sales_Month;
use fmcg_sales_analysis;