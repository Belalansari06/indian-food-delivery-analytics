-- EXPLORATORY DATA ANALYSIS (EDA)

USE food_delivery_analytics;

-- 1. BUSINESS OVERVIEW

SELECT
    COUNT(*) AS total_orders,

    ROUND(SUM(gross_order_value_inr), 2) AS total_gross_order_value,

    ROUND(AVG(gross_order_value_inr), 2) AS average_order_value,

    ROUND(SUM(platform_net_profit_inr), 2) AS total_platform_net_profit,

    ROUND(AVG(platform_net_profit_inr), 2) AS average_platform_net_profit,

    ROUND(AVG(food_bill_inr), 2) AS average_food_bill

FROM food_delivery;



-- 2. MONTHLY ORDER AND SALES TRENDS

SELECT
    DATE_FORMAT(order_timestamp, '%Y-%m') AS order_month,
    COUNT(*) AS total_orders,
    ROUND(SUM(gross_order_value_inr), 2) AS total_gross_value,
    ROUND(AVG(gross_order_value_inr), 2) AS average_order_value

FROM food_delivery

GROUP BY DATE_FORMAT(order_timestamp, '%Y-%m')

ORDER BY order_month;


-- 3. DELIVERY PLATFORM PERFORMANCE

SELECT
    delivery_platform,
    COUNT(*) AS total_orders,

    ROUND(SUM(gross_order_value_inr), 2) AS total_gross_value,

    ROUND(AVG(gross_order_value_inr), 2) AS average_order_value,

    ROUND(SUM(platform_net_profit_inr), 2) AS total_net_profit,

    ROUND(AVG(platform_net_profit_inr), 2) AS average_net_profit,

    ROUND(
        SUM(is_order_cancelled = 1) * 100.0 / COUNT(*), 2
    ) AS cancellation_percentage

FROM food_delivery

GROUP BY delivery_platform

ORDER BY total_gross_value DESC;


-- 4. CUSTOMER SEGMENT ANALYSIS

SELECT
    CASE
        WHEN is_pro_subscriber = 1 THEN 'Pro Subscriber'
        ELSE 'Non-Pro Subscriber'
    END AS customer_segment,

    COUNT(*) AS total_orders,

    ROUND(AVG(gross_order_value_inr), 2) AS average_order_value,

    ROUND(AVG(discount_applied_inr), 2) AS average_discount,

    ROUND(AVG(platform_net_profit_inr), 2) AS average_net_profit

FROM food_delivery

GROUP BY is_pro_subscriber;

-- 5. CUISINE PERFORMANCE ANALYSIS

SELECT
    cuisine_preference,
    COUNT(*) AS total_orders,
    ROUND(SUM(gross_order_value_inr), 2) AS total_gross_value,
    ROUND(AVG(gross_order_value_inr), 2) AS average_order_value,
    ROUND(AVG(platform_net_profit_inr), 2) AS average_net_profit

FROM food_delivery

GROUP BY cuisine_preference

ORDER BY total_gross_value DESC;

-- 6. CITY-WISE PERFORMANCE

SELECT
    city,
    COUNT(*) AS total_orders,
    ROUND(SUM(gross_order_value_inr), 2) AS total_gross_value,
    ROUND(AVG(gross_order_value_inr), 2) AS average_order_value

FROM food_delivery

GROUP BY city

ORDER BY total_gross_value DESC
LIMIT 10;

-- 7. CUSTOMER RATING BY PLATFORM

SELECT
    delivery_platform,
    COUNT(*) AS total_rated_orders,
    ROUND(AVG(customer_rating), 2) AS average_rating,
    SUM(customer_rating = 5) AS five_star_orders,
    SUM(customer_rating = 1) AS one_star_orders

FROM food_delivery

WHERE customer_rating IS NOT NULL

GROUP BY delivery_platform

ORDER BY average_rating DESC;

-- 8. PAYMENT METHOD ANALYSIS

SELECT
    payment_method,
    COUNT(*) AS total_orders,

    ROUND(
        COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 2
    ) AS order_percentage,

    ROUND(SUM(gross_order_value_inr), 2) AS total_gross_value,

    ROUND(AVG(gross_order_value_inr), 2) AS average_order_value

FROM food_delivery

GROUP BY payment_method

ORDER BY total_orders DESC;

-- 9. ORDER CANCELLATION ANALYSIS

SELECT
    delivery_platform,

    COUNT(*) AS total_orders,

    SUM(is_order_cancelled = 1) AS cancelled_orders,

    ROUND(
        SUM(is_order_cancelled = 1) * 100.0 / COUNT(*), 2
    ) AS cancellation_percentage

FROM food_delivery

GROUP BY delivery_platform

ORDER BY cancellation_percentage DESC;

