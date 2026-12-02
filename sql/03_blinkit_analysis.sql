
-- =====================================================
-- BLINKIT GROCERY SALES ANALYSIS
-- FILE: 03_blinkit_analysis.sql
-- PURPOSE: Business Analysis using SQL
-- TABLE: blinkit_sales_clean
-- TOTAL RECORDS: 8,523
-- =====================================================

USE blinkit_db;


-- =====================================================
-- 1. What is the total sales revenue?
-- =====================================================

SELECT
    ROUND(SUM(CAST(Item_Outlet_Sales AS DECIMAL(12,2))), 2)
    AS Total_Sales
FROM blinkit_sales_clean;


-- =====================================================
-- 2. What is the average sales value per record?
-- =====================================================

SELECT
    ROUND(AVG(CAST(Item_Outlet_Sales AS DECIMAL(12,2))), 2)
    AS Average_Sales
FROM blinkit_sales_clean;


-- =====================================================
-- 3. Which item categories generate the highest sales?
-- =====================================================

SELECT
    Item_Type,
    ROUND(SUM(CAST(Item_Outlet_Sales AS DECIMAL(12,2))), 2)
    AS Total_Sales
FROM blinkit_sales_clean
GROUP BY Item_Type
ORDER BY Total_Sales DESC;


-- =====================================================
-- 4. Which outlet types generate the highest sales?
-- =====================================================

SELECT
    Outlet_Type,
    ROUND(SUM(CAST(Item_Outlet_Sales AS DECIMAL(12,2))), 2)
    AS Total_Sales
FROM blinkit_sales_clean
GROUP BY Outlet_Type
ORDER BY Total_Sales DESC;


-- =====================================================
-- 5. Which location tier contributes the most sales?
-- =====================================================

SELECT
    Outlet_Location_Type,
    ROUND(SUM(CAST(Item_Outlet_Sales AS DECIMAL(12,2))), 2)
    AS Total_Sales
FROM blinkit_sales_clean
GROUP BY Outlet_Location_Type
ORDER BY Total_Sales DESC;


-- =====================================================
-- 6. Which individual outlets generate the highest sales?
-- =====================================================

SELECT
    Outlet_Identifier,
    ROUND(SUM(CAST(Item_Outlet_Sales AS DECIMAL(12,2))), 2)
    AS Total_Sales
FROM blinkit_sales_clean
GROUP BY Outlet_Identifier
ORDER BY Total_Sales DESC;

-- ========================================================
-- 7. How do sales differ by item fat-content classification?
-- ========================================================

SELECT
    Item_Fat_Content,
    COUNT(*) AS Total_Records,
    ROUND(AVG(CAST(Item_Outlet_Sales AS DECIMAL(12,2))), 2)
    AS Average_Sales,
    ROUND(SUM(CAST(Item_Outlet_Sales AS DECIMAL(12,2))), 2)
    AS Total_Sales
FROM blinkit_sales_clean
GROUP BY Item_Fat_Content
ORDER BY Total_Sales DESC;


-- =====================================================
-- 8. Which outlet size contributes the most sales?
-- Missing outlet sizes are excluded.
-- =====================================================

SELECT
    Outlet_Size,
    COUNT(*) AS Total_Records,
    ROUND(SUM(CAST(Item_Outlet_Sales AS DECIMAL(12,2))), 2)
    AS Total_Sales
FROM blinkit_sales_clean
WHERE Outlet_Size IS NOT NULL
  AND TRIM(Outlet_Size) <> ''
GROUP BY Outlet_Size
ORDER BY Total_Sales DESC;


-- =====================================================
-- 9. Which item categories have the highest average sales?
-- =====================================================

SELECT
    Item_Type,
    COUNT(*) AS Total_Records,
    ROUND(AVG(CAST(Item_Outlet_Sales AS DECIMAL(12,2))), 2)
    AS Average_Sales
FROM blinkit_sales_clean
GROUP BY Item_Type
ORDER BY Average_Sales DESC;


-- =====================================================
-- 10. Which outlets have the highest average sales?
-- =====================================================

SELECT
    Outlet_Identifier,
    COUNT(*) AS Total_Records,
    ROUND(AVG(CAST(Item_Outlet_Sales AS DECIMAL(12,2))), 2)
    AS Average_Sales
FROM blinkit_sales_clean
GROUP BY Outlet_Identifier
ORDER BY Average_Sales DESC;


-- =====================================================
-- 11. Which item categories have the highest average MRP?
-- =====================================================

SELECT
    Item_Type,
    ROUND(AVG(CAST(Item_MRP AS DECIMAL(12,2))), 2)
    AS Average_MRP
FROM blinkit_sales_clean
GROUP BY Item_Type
ORDER BY Average_MRP DESC;

-- =====================================================
-- 12. How many distinct products are in the dataset?
-- =====================================================

SELECT
    COUNT(DISTINCT Item_Identifier) AS Distinct_Products
FROM blinkit_sales_clean;

