-- Check 1 – Duplicate orders

SELECT
    COUNT(*) AS total_records,
    COUNT(DISTINCT order_id) AS unique_orders,
    COUNT(*) - COUNT(DISTINCT order_id) AS duplicate_orders
FROM food_delivery;


-- Check 2 – Missing values

SELECT
    SUM(order_id IS NULL) AS missing_order_id,
    SUM(first_name IS NULL) AS missing_first_name,
    SUM(city IS NULL) AS missing_city,
    SUM(delivery_platform IS NULL) AS missing_platform,
    SUM(order_timestamp IS NULL) AS missing_date,
    SUM(gross_order_value_inr IS NULL) AS missing_gross_value
FROM food_delivery;

-- Check 3 – Subscription status

SELECT
    is_pro_subscriber,
    COUNT(*) AS total_orders
FROM food_delivery
GROUP BY is_pro_subscriber;

-- Check 4 – Cancellation status

SELECT
    is_order_cancelled,
    COUNT(*) AS total_orders
FROM food_delivery
GROUP BY is_order_cancelled;

-- Check 5 – Financial summary

SELECT
    MIN(gross_order_value_inr) AS minimum_gross_value,
    MAX(gross_order_value_inr) AS maximum_gross_value,
    ROUND(AVG(gross_order_value_inr), 2) AS average_order_value,
    ROUND(SUM(gross_order_value_inr), 2) AS total_gross_sales
FROM food_delivery;

-- Expected cancellation rate:
SELECT
    COUNT(*) AS total_orders,
    SUM(is_order_cancelled = 1) AS cancelled_orders,
    ROUND(
        SUM(is_order_cancelled = 1) * 100.0 / COUNT(*),
        2
    ) AS cancellation_rate
FROM food_delivery;


-- Financial Summary

SELECT 
    min(gross_order_value_inr) as mimimum_order_value,
    MAX(gross_order_value_inr) as Maximum_order_value,
    ROUND(AVG(gross_order_value_inr), 2) AS average_order_value,
    ROUND(SUM(gross_order_value_inr), 2) AS total_gross_sales
FROM food_delivery;


-- Check 6: Customer Age Validation

SELECT 
    MIN(age) as minimum_age,
    MAX(age) as maximum_age,
    AVG(age) as average_age,
    SUM(age is NULL) as missing_age,
    SUM(age = 0) AS zero_age
FROM food_delivery;

-- Check 7: Customer Rating Validation

SELECT
    customer_rating,
    COUNT(*) AS total_orders
FROM food_delivery
GROUP BY customer_rating
ORDER BY customer_rating DESC;

-- Check 8: Delivery Time Validation

SELECT
    MIN(delivery_time_mins) AS minimum_delivery_time,
    MAX(delivery_time_mins) AS maximum_delivery_time,
    ROUND(AVG(delivery_time_mins), 2) AS average_delivery_time,
    SUM(delivery_time_mins = 0) AS zero_delivery_time,
    SUM(delivery_time_mins IS NULL) AS missing_delivery_time
FROM food_delivery;

-- Check 9: Financial Data Validation

SELECT
    COUNT(*) AS total_orders,

    SUM(food_bill_inr < 0) AS negative_food_bills,

    SUM(discount_applied_inr < 0) AS negative_discounts,

    SUM(delivery_fee_inr < 0) AS negative_delivery_fees,

    SUM(gross_order_value_inr < 0) AS negative_gross_values,

    SUM(platform_net_profit_inr < 0) AS negative_platform_profits

FROM food_delivery;

-- Calculate the percentage of loss-making orders

SELECT
    COUNT(*) AS total_orders,
    SUM(platform_net_profit_inr < 0) AS loss_making_orders,
    ROUND(
        SUM(platform_net_profit_inr < 0) * 100.0 / COUNT(*),
        2
    ) AS loss_making_order_percentage
FROM food_delivery;

--Loss-making orders by delivery platform

SELECT
    delivery_platform,
    COUNT(*) AS total_orders,
    SUM(platform_net_profit_inr < 0) AS loss_making_orders,
    ROUND(
        SUM(platform_net_profit_inr < 0) * 100.0 / COUNT(*),
        2
    ) AS loss_making_percentage,
    ROUND(AVG(platform_net_profit_inr), 2) AS average_net_profit
FROM food_delivery
GROUP BY delivery_platform
ORDER BY loss_making_percentage DESC;


-- Investigating the financial structure

-- 7. FINANCIAL VALIDATION

-- 7.1 Compare actual and expected gross value
-- 7.2 Calculate overall financial difference
-- 7.3 Analyse difference by delivery platform
-- 7.4 Analyse difference by food bill category

SELECT
    COUNT(*) AS total_orders,

    SUM(
        gross_order_value_inr <>
        (food_bill_inr - discount_applied_inr + delivery_fee_inr)
    ) AS mismatched_orders,

    ROUND(
        SUM(
            gross_order_value_inr <>
            (food_bill_inr - discount_applied_inr + delivery_fee_inr)
        ) * 100.0 / COUNT(*),
        2
    ) AS mismatch_percentage

FROM food_delivery;

SELECT
    order_id,
    food_bill_inr,
    discount_applied_inr,
    delivery_fee_inr,
    gross_order_value_inr,

    (food_bill_inr - discount_applied_inr
     + delivery_fee_inr) AS expected_gross_value

FROM food_delivery
LIMIT 5;


SELECT
    COUNT(*) AS total_orders,

    ROUND(
        AVG(
            gross_order_value_inr -
            (food_bill_inr - discount_applied_inr + delivery_fee_inr)
        ), 2
    ) AS average_difference,

    ROUND(
        MIN(
            gross_order_value_inr -
            (food_bill_inr - discount_applied_inr + delivery_fee_inr)
        ), 2
    ) AS minimum_difference,

    ROUND(
        MAX(
            gross_order_value_inr -
            (food_bill_inr - discount_applied_inr + delivery_fee_inr)
        ), 2
    ) AS maximum_difference

FROM food_delivery;

SELECT
    delivery_platform,
    COUNT(*) AS total_orders,

    ROUND(
        AVG(
            gross_order_value_inr -
            (food_bill_inr - discount_applied_inr + delivery_fee_inr)
        ), 2
    ) AS average_extra_amount,

    ROUND(
        MIN(
            gross_order_value_inr -
            (food_bill_inr - discount_applied_inr + delivery_fee_inr)
        ), 2
    ) AS minimum_extra_amount,

    ROUND(
        MAX(
            gross_order_value_inr -
            (food_bill_inr - discount_applied_inr + delivery_fee_inr)
        ), 2
    ) AS maximum_extra_amount

FROM food_delivery
GROUP BY delivery_platform
ORDER BY average_extra_amount DESC;

SELECT
    CASE
        WHEN food_bill_inr < 500 THEN 'Below 500'
        WHEN food_bill_inr < 1000 THEN '500 - 999'
        WHEN food_bill_inr < 1500 THEN '1000 - 1499'
        ELSE '1500 and above'
    END AS food_bill_category,

    COUNT(*) AS total_orders,

    ROUND(
        AVG(
            gross_order_value_inr -
            (food_bill_inr - discount_applied_inr + delivery_fee_inr)
        ), 2
    ) AS average_extra_amount

FROM food_delivery
GROUP BY food_bill_category
ORDER BY MIN(food_bill_inr);

/*
FINDINGS:

1. Gross order value does not match the assumed
   formula:
   Food Bill - Discount + Delivery Fee.

2. Average difference across 1 million orders
   is approximately ₹29.51.

3. The average difference remains nearly constant
   across delivery platforms and food bill categories.

4. Since the dataset is synthetic, the difference
   may reflect an underlying data-generation rule.

5. The additional amount is not confirmed as a
   platform fee and has not been modified.
*/


-- Check categorical values
SELECT
    gender,
    COUNT(*) AS total_records
FROM food_delivery
GROUP BY gender;

--delivery platforms
SELECT
    delivery_platform,
    COUNT(*) AS total_orders
FROM food_delivery
GROUP BY delivery_platform
ORDER BY total_orders DESC;

--categorical check — payment methods
SELECT
    payment_method,
    COUNT(*) AS total_orders
FROM food_delivery
GROUP BY payment_method
ORDER BY total_orders DESC;
