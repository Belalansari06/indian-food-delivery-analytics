# Data Dictionary – Indian Food Delivery Analytics

This document describes the columns used in the Indian Food Delivery Analytics project.

| Column Name | Description |
|---|---|
| `order_id` | Unique identifier assigned to each order |
| `order_timestamp` | Date on which the order was placed |
| `first_name` | Customer's first name |
| `last_name` | Customer's last name |
| `age` | Customer's age |
| `gender` | Customer's gender |
| `city` | Customer's city |
| `state` | Customer's state |
| `pincode` | Customer's postal PIN code |
| `delivery_platform` | Platform through which the order was placed |
| `cuisine_preference` | Cuisine category associated with the order |
| `meal_slot` | Meal period associated with the order |
| `is_pro_subscriber` | Indicates whether the customer has a Pro subscription |
| `food_bill_inr` | Food bill amount in INR |
| `discount_applied_inr` | Discount applied to the order in INR |
| `delivery_fee_inr` | Delivery fee charged in INR |
| `gross_order_value_inr` | Gross order value recorded for the order in INR |
| `platform_net_profit_inr` | Net profit attributed to the platform in INR |
| `payment_method` | Payment method used for the order |
| `delivery_time_mins` | Time taken to deliver the order, measured in minutes |
| `customer_rating` | Rating provided for the order |
| `is_order_cancelled` | Indicates whether the order was cancelled |

## Important Notes

- The dataset contains 1,000,000 order records and 22 columns.
- Monetary values are recorded in Indian Rupees (INR).
- `is_pro_subscriber` represents subscription status.
- `is_order_cancelled` represents cancellation status.
- The dataset does not contain a dedicated Customer ID. Customer-level analysis uses customer names as a proxy, which has limitations.
- The dataset was synthetically generated and may not reflect real-world data.
