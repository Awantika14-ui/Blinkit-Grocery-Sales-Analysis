
-- ==========================================
-- BLINKIT GROCERY SALES ANALYSIS
-- FILE: 01_setup_and_import.sql
-- PURPOSE: Database and Table Setup
-- ==========================================


-- STEP 1: CREATE DATABASE

CREATE DATABASE IF NOT EXISTS blinkit_db;

USE blinkit_db;


-- STEP 2: CREATE FINAL SALES TABLE

CREATE TABLE IF NOT EXISTS blinkit_sales (

    id INT AUTO_INCREMENT PRIMARY KEY,
    Item_Identifier VARCHAR(20),
    Item_Weight DECIMAL(10,2),
    Item_Fat_Content VARCHAR(20),
    Item_Visibility DECIMAL(10,6),
    Item_Type VARCHAR(50),
    Item_MRP DECIMAL(10,2),
    Outlet_Identifier VARCHAR(20),
    Outlet_Establishment_Year INT,
    Outlet_Size VARCHAR(20),
    Outlet_Location_Type VARCHAR(20),
    Outlet_Type VARCHAR(30),
    Item_Outlet_Sales DECIMAL(10,2)

);


-- STEP 3: CREATE STAGING TABLE

-- All columns are VARCHAR to allow raw CSV import,
-- including blank or missing values.

CREATE TABLE IF NOT EXISTS blinkit_sales_stage (

    Item_Identifier VARCHAR(50),
    Item_Weight VARCHAR(50),
    Item_Fat_Content VARCHAR(50),
    Item_Visibility VARCHAR(50),
    Item_Type VARCHAR(50),
    Item_MRP VARCHAR(50),
    Outlet_Identifier VARCHAR(50),
    Outlet_Establishment_Year VARCHAR(50),
    Outlet_Size VARCHAR(50),
    Outlet_Location_Type VARCHAR(50),
    Outlet_Type VARCHAR(50),
    Item_Outlet_Sales VARCHAR(50)

);


-- STEP 4: VERIFY TABLES

SHOW TABLES;


-- STEP 5: VERIFY STAGING TABLE STRUCTURE

DESCRIBE blinkit_sales_stage;

