CREATE TABLE public.ecommerce_return_
(
    order_id VARCHAR(20),
    customer_id VARCHAR(20),
    age INTEGER,
    account_age_days INTEGER,
    customer_segment VARCHAR(30),
    country VARCHAR(10),
    platform VARCHAR(30),
    device_type VARCHAR(30),
    payment_method VARCHAR(40),
    product_category VARCHAR(40),

    avg_order_value_usd NUMERIC(10,2),
    refund_amount_requested_usd NUMERIC(10,2),

    is_high_value_item INTEGER,
    discount_used INTEGER,

    order_date DATE,
    return_date DATE,
    days_to_return INTEGER,

    return_reason VARCHAR(100),

    total_orders_lifetime INTEGER,
    total_returns_lifetime INTEGER,
    return_rate_pct NUMERIC(10,2),

    item_returned_opened INTEGER,
    return_packaging_intact INTEGER,
    photo_evidence_provided INTEGER,
    tracking_number_valid INTEGER,

    shipping_carrier VARCHAR(30),

    address_change_before_delivery INTEGER,
    refund_to_different_account INTEGER,
    multiple_accounts_flag INTEGER,

    customer_support_contacts INTEGER,
    previous_dispute_count INTEGER,
    wishlist_to_cart_time_hrs NUMERIC(10,2),

    review_left_after_return INTEGER,

    abuse_type VARCHAR(50),
    abuse_label INTEGER
);

select * from ecommerce_return_raw

SELECT *
FROM public.ecommerce_return_raw
LIMIT 40;

# Total no of Return Requests 
SELECT COUNT(*) AS total_return_requests
FROM public.ecommerce_return_raw;

#Unique Customers
SELECT COUNT(DISTINCT customer_id) AS unique_customers
FROM public.ecommerce_return_raw;

#Highest Refund Amount
SELECT MAX(refund_amount_requested_usd) AS highest_refund
FROM public.ecommerce_return_raw;

#Returns above $500
SELECT
    order_id,
    customer_id,
    product_category,
    refund_amount_requested_usd,
    abuse_type
FROM public.ecommerce_return_raw
WHERE refund_amount_requested_usd > 500
ORDER BY refund_amount_requested_usd DESC;

#Return request by type
SELECT
    abuse_type,
    COUNT(*) AS total_cases
FROM public.ecommerce_return_raw
GROUP BY abuse_type
ORDER BY total_cases DESC;

#Returns by category
SELECT
    product_category,
    COUNT(*) AS total_returns,
    AVG(refund_amount_requested_usd) AS average_refund
FROM public.ecommerce_return_raw
GROUP BY product_category
ORDER BY total_returns DESC;

#Top 10 customers by refund amount
SELECT
    customer_id,
    COUNT(*) AS total_returns,
    SUM(refund_amount_requested_usd) AS total_refund
FROM public.ecommerce_return_raw
GROUP BY customer_id
ORDER BY total_refund DESC
LIMIT 10;

#Return request by country
SELECT
    country,
    COUNT(*) AS total_returns,
    SUM(refund_amount_requested_usd) AS total_refund
FROM public.ecommerce_return_raw
GROUP BY country
ORDER BY total_returns DESC;

#Most common returns reasons
SELECT
    return_reason,
    COUNT(*) AS total_returns
FROM public.ecommerce_return_raw
GROUP BY return_reason
ORDER BY total_returns DESC;

 SELECT
    customer_id,
    COUNT(*) AS total_returns,
    SUM(refund_amount_requested_usd) AS total_refund
FROM public.ecommerce_return_raw
GROUP BY customer_id
HAVING COUNT(*) > 5 
ORDER BY total_returns DESC;

#Average return time by abuse type
SELECT
    abuse_type,
    AVG(days_to_return) AS average_return_days
FROM public.ecommerce_return_raw
GROUP BY abuse_type
ORDER BY average_return_days DESC;