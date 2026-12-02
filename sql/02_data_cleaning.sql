
-- ==========================================
-- BLINKIT GROCERY SALES ANALYSIS
-- FILE: 02_data_cleaning.sql
-- PURPOSE: Data Cleaning
-- ==========================================

USE blinkit_db;


-- ==========================================
-- STEP 1: CREATE CLEAN TABLE
-- ==========================================

-- Create a separate table using the staging
-- table structure.

CREATE TABLE blinkit_sales_clean
LIKE blinkit_sales_stage;


-- ==========================================
-- STEP 2: HANDLE MISSING ITEM WEIGHT
-- ==========================================

-- Use the known weight of the same product
-- wherever a matching weight is available.

INSERT INTO blinkit_sales_clean
SELECT
    s.Item_Identifier,
    COALESCE(
        NULLIF(TRIM(s.Item_Weight), ''),
        CAST(w.known_weight AS CHAR)
    ) AS Item_Weight,
    s.Item_Fat_Content,
    s.Item_Visibility,
    s.Item_Type,
    s.Item_MRP,
    s.Outlet_Identifier,
    s.Outlet_Establishment_Year,
    s.Outlet_Size,
    s.Outlet_Location_Type,
    s.Outlet_Type,
    s.Item_Outlet_Sales
FROM blinkit_sales_stage AS s
LEFT JOIN (
    SELECT
        Item_Identifier,
        MAX(CAST(Item_Weight AS DECIMAL(10,2))) AS known_weight
    FROM blinkit_sales_stage
    WHERE Item_Weight IS NOT NULL
      AND TRIM(Item_Weight) <> ''
    GROUP BY Item_Identifier
) AS w
ON s.Item_Identifier = w.Item_Identifier;


-- ==========================================
-- STEP 3: HANDLE MISSING OUTLET SIZE
-- ==========================================

-- OUT017 and OUT045 assigned Small based on
-- the matching Tier 2 Supermarket Type1 outlet.
-- OUT010 remains missing due to insufficient evidence.

SET SQL_SAFE_UPDATES = 0;

UPDATE blinkit_sales_clean
SET Outlet_Size = 'Small'
WHERE Outlet_Identifier IN ('OUT017', 'OUT045')
  AND (Outlet_Size IS NULL OR TRIM(Outlet_Size) = '');


-- ==========================================
-- STEP 4: STANDARDIZE ITEM FAT CONTENT
-- ==========================================

-- LF and Low Fat become Low Fat.
-- reg and Regular become Regular.

UPDATE blinkit_sales_clean
SET Item_Fat_Content = CASE
    WHEN LOWER(TRIM(Item_Fat_Content)) IN ('lf', 'low fat')
        THEN 'Low Fat'
    WHEN LOWER(TRIM(Item_Fat_Content)) IN ('reg', 'regular')
        THEN 'Regular'
    ELSE Item_Fat_Content
END;


-- ==========================================
-- STEP 5: CLASSIFY NON-CONSUMABLE PRODUCTS
-- ==========================================

-- Household, Health and Hygiene, and Others
-- are classified as Non-Edible.

UPDATE blinkit_sales_clean
SET Item_Fat_Content = 'Non-Edible'
WHERE Item_Type IN (
    'Household',
    'Health and Hygiene',
    'Others'
);


-- ==========================================
-- STEP 6: INVESTIGATE ZERO ITEM VISIBILITY
-- ==========================================

-- Check the number of records with zero visibility.

SELECT
    COUNT(*) AS zero_visibility_records
FROM blinkit_sales_clean
WHERE CAST(Item_Visibility AS DECIMAL(10,6)) = 0;


-- Check zero visibility by item type.

SELECT
    Item_Type,
    COUNT(*) AS zero_visibility_records
FROM blinkit_sales_clean
WHERE CAST(Item_Visibility AS DECIMAL(10,6)) = 0
GROUP BY Item_Type
ORDER BY zero_visibility_records DESC;


-- Check minimum, maximum and average visibility.

SELECT
    MIN(CAST(Item_Visibility AS DECIMAL(10,6))) AS min_visibility,
    MAX(CAST(Item_Visibility AS DECIMAL(10,6))) AS max_visibility,
    AVG(CAST(Item_Visibility AS DECIMAL(10,6))) AS avg_visibility
FROM blinkit_sales_clean;

-- Decision: Retain zero visibility values.
-- They are not replaced because their meaning is uncertain.


-- ==========================================
-- STEP 7: VERIFY TOTAL RECORDS
-- ==========================================

SELECT COUNT(*) AS total_records
FROM blinkit_sales_clean;


-- ==========================================
-- STEP 8: CHECK MISSING VALUES
-- ==========================================

SELECT
    SUM(CASE
        WHEN Item_Weight IS NULL OR TRIM(Item_Weight) = ''
        THEN 1 ELSE 0
    END) AS missing_item_weight,

    SUM(CASE
        WHEN Outlet_Size IS NULL OR TRIM(Outlet_Size) = ''
        THEN 1 ELSE 0
    END) AS missing_outlet_size

FROM blinkit_sales_clean;


-- ==========================================
-- STEP 9: VERIFY FAT CONTENT
-- ==========================================

SELECT
    Item_Fat_Content,
    COUNT(*) AS total_records
FROM blinkit_sales_clean
GROUP BY Item_Fat_Content
ORDER BY Item_Fat_Content;


-- ==========================================
-- STEP 10: RESTORE SAFE UPDATE MODE
-- ==========================================

SET SQL_SAFE_UPDATES = 1;
