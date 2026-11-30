-- Active: 1795285913113@@localhost@3306@food_delivery_analytics

-- ==========================================
-- PROJECT: Indian Food Delivery Analytics
-- STEP 1: DATABASE CREATION
-- ==========================================

CREATE DATABASE IF NOT EXISTS food_delivery_analytics;

-- Select the project database
USE food_delivery_analytics;

-- Verify database creation
SELECT DATABASE();

-- Display available databases
SHOW DATABASES;

SELECT DATABASE();

SELECT
    DATABASE() AS current_database,
    VERSION() AS mysql_version,
    @@local_infile AS local_infile_status;



-- ==========================================
-- CREATE FOOD_DELIVERY TABLE
-- ==========================================

USE food_delivery_analytics;

CREATE TABLE food_delivery (
    order_id VARCHAR(20) PRIMARY KEY,
    order_timestamp DATE,
    first_name VARCHAR(100),
    last_name VARCHAR(100),
    age TINYINT UNSIGNED,
    gender VARCHAR(20),
    city VARCHAR(100),
    state VARCHAR(100),
    pincode VARCHAR(10),
    delivery_platform VARCHAR(50),
    cuisine_preference VARCHAR(100),
    meal_slot VARCHAR(50),
    is_pro_subscriber TINYINT(1),
    food_bill_inr DECIMAL(12,2),
    discount_applied_inr DECIMAL(12,2),
    delivery_fee_inr DECIMAL(12,2),
    gross_order_value_inr DECIMAL(12,2),
    platform_net_profit_inr DECIMAL(12,2),
    payment_method VARCHAR(100),
    delivery_time_mins SMALLINT UNSIGNED,
    customer_rating TINYINT UNSIGNED,
    is_order_cancelled TINYINT(1)
) ENGINE=InnoDB;

-- Verify table creation
SHOW TABLES;

-- Check table structure
DESCRIBE food_delivery;

SELECT *
FROM food_delivery;

SELECT
    COUNT(*) AS total_records,
    COUNT(order_timestamp) AS valid_dates,
    SUM(order_timestamp IS NULL) AS missing_dates
FROM food_delivery;