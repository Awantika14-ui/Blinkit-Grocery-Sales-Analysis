
-- ==========================================
-- BLINKIT GROCERY SALES ANALYSIS
-- Step 4: Advanced Business Analysis
-- ==========================================

USE blinkit_db;


-- Query 18: Top 10 Products by Total Sales

SELECT
    Item_Identifier,
    SUM(CAST(Item_Outlet_Sales AS DECIMAL(10,2))) AS Total_Sales
FROM blinkit_sales_clean
GROUP BY Item_Identifier
ORDER BY Total_Sales DESC
LIMIT 10;


-- Query 19: Sales Contribution and Cumulative Percentage by Item Type

WITH category_sales AS (
    SELECT
        Item_Type,
        SUM(CAST(Item_Outlet_Sales AS DECIMAL(10,2))) AS Total_Sales
    FROM blinkit_sales_clean
    GROUP BY Item_Type
)

SELECT
    Item_Type,
    Total_Sales,

    ROUND(
        Total_Sales * 100 / SUM(Total_Sales) OVER (),
        2
    ) AS Sales_Contribution_Percentage,

    ROUND(
        SUM(Total_Sales) OVER (
            ORDER BY Total_Sales DESC
        ) * 100 / SUM(Total_Sales) OVER (),
        2
    ) AS Cumulative_Sales_Percentage

FROM category_sales
ORDER BY Total_Sales DESC;


-- Query 20: Outlet Performance Ranking

SELECT
    Outlet_Identifier,
    ROUND(
        SUM(CAST(Item_Outlet_Sales AS DECIMAL(10,2))),
        2
    ) AS Total_Sales,

    RANK() OVER (
        ORDER BY SUM(CAST(Item_Outlet_Sales AS DECIMAL(10,2))) DESC
    ) AS Sales_Rank

FROM blinkit_sales_clean
GROUP BY Outlet_Identifier;


-- Query 21: Sales by Price Range

SELECT
    CASE
        WHEN CAST(Item_MRP AS DECIMAL(10,2)) < 100
            THEN 'Low Price'
        WHEN CAST(Item_MRP AS DECIMAL(10,2)) < 200
            THEN 'Medium Price'
        ELSE 'High Price'
    END AS Price_Range,

    COUNT(*) AS Total_Records,

    ROUND(
        SUM(CAST(Item_Outlet_Sales AS DECIMAL(10,2))),
        2
    ) AS Total_Sales

FROM blinkit_sales_clean
GROUP BY Price_Range
ORDER BY Total_Sales DESC;


