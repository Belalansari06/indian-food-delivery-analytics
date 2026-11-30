
-- ============================================
-- INDIAN FOOD DELIVERY ANALYTICS
-- 03. DATA CLEANING DOCUMENTATION
-- ============================================

USE food_delivery_analytics;

-- Data cleaning was performed in Excel
-- before importing the cleaned CSV into MySQL.

-- 1. Order ID
-- Removed the 'FOOD_CUST_' prefix.
-- Preserved leading zeros.

-- 2. First Name
-- Removed numeric suffixes from customer names.

-- 3. Data Import
-- Imported the cleaned CSV into food_delivery.
-- Total records imported: 1,000,000.

-- 4. Date Validation
-- Initial date import resulted in NULL values.
-- Re-imported and corrected order_timestamp.
-- Valid dates after correction: 1,000,000.

-- 5. Financial Validation
-- Gross order value does not match the assumed formula:
-- Food Bill - Discount + Delivery Fee.
-- Average unexplained difference: approximately ₹29.51.
-- Retained original values; no assumptions made about
-- the unexplained amount.

-- 6. Duplicate Validation
-- No duplicate order IDs detected.
-- No identical records detected using selected columns.

-- Note:
-- Original data is preserved in original_data.csv.
-- Cleaned data is stored in original_data - Cleaned.csv.
