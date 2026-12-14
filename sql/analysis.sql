
-- =====================================================
-- PROJECT: NOVACART E-COMMERCE SALES ANALYSIS
-- TOOL: MySQL 8.4.7
-- DATABASE: novacart_analytics
-- TABLE: orders
-- PURPOSE: Business performance and sales analysis
-- =====================================================


-- =====================================================
-- 1. OVERALL BUSINESS KPIs
-- =====================================================

SELECT
    COUNT(DISTINCT order_id) AS total_orders,
    COUNT(DISTINCT customer_id) AS unique_customers,
    SUM(quantity) AS total_units_sold,

    ROUND(SUM(net_sales), 2) AS total_sales,

    ROUND(SUM(quantity * unit_cost), 2) AS total_cost,

    ROUND(
        SUM(net_sales) - SUM(quantity * unit_cost),
        2
    ) AS total_profit,

    ROUND(
        (SUM(net_sales) - SUM(quantity * unit_cost))
        / SUM(net_sales) * 100,
        2
    ) AS profit_margin

FROM orders

WHERE order_status = 'Delivered'
  AND quantity > 0
  AND quantity < 10
  AND net_sales IS NOT NULL
  AND net_sales > 0;




-- =====================================================
-- 2. MONTHLY SALES ANALYSIS
-- =====================================================

SELECT
    MONTH(order_date) AS month_number,
    MONTHNAME(order_date) AS month_name,

    COUNT(DISTINCT order_id) AS total_orders,

    SUM(quantity) AS total_units_sold,

    ROUND(SUM(net_sales), 2) AS total_sales,

    ROUND(
        SUM(quantity * unit_cost), 2
    ) AS total_cost,

    ROUND(
        SUM(net_sales) - SUM(quantity * unit_cost),
        2
    ) AS total_profit,

    ROUND(
        (
            SUM(net_sales) - SUM(quantity * unit_cost)
        ) / SUM(net_sales) * 100,
        2
    ) AS profit_margin

FROM orders

WHERE order_status = 'Delivered'
  AND quantity > 0
  AND quantity < 10
  AND net_sales IS NOT NULL
  AND net_sales > 0
  AND order_date IS NOT NULL

GROUP BY
    MONTH(order_date),
    MONTHNAME(order_date)

ORDER BY month_number;



-- =====================================================
-- 3. PRODUCT PERFORMANCE ANALYSIS
-- =====================================================

SELECT
    product_name,

    COUNT(DISTINCT order_id) AS total_orders,

    SUM(quantity) AS units_sold,

    ROUND(SUM(net_sales), 2) AS total_sales,

    ROUND(
        SUM(quantity * unit_cost), 2
    ) AS total_cost,

    ROUND(
        SUM(net_sales) - SUM(quantity * unit_cost),
        2
    ) AS total_profit,

    ROUND(
        (
            SUM(net_sales) - SUM(quantity * unit_cost)
        ) / SUM(net_sales) * 100,
        2
    ) AS profit_margin

FROM orders

WHERE order_status = 'Delivered'
  AND quantity > 0
  AND quantity < 10
  AND net_sales IS NOT NULL
  AND net_sales > 0

GROUP BY product_name

ORDER BY total_sales DESC;



-- =====================================================
-- 4. CATEGORY PERFORMANCE ANALYSIS
-- =====================================================

SELECT
    category,

    COUNT(DISTINCT order_id) AS total_orders,

    COUNT(DISTINCT product_name) AS total_products,

    SUM(quantity) AS units_sold,

    ROUND(SUM(net_sales), 2) AS total_sales,

    ROUND(
        SUM(quantity * unit_cost), 2
    ) AS total_cost,

    ROUND(
        SUM(net_sales) - SUM(quantity * unit_cost),
        2
    ) AS total_profit,

    ROUND(
        (
            SUM(net_sales) - SUM(quantity * unit_cost)
        ) / SUM(net_sales) * 100,
        2
    ) AS profit_margin

FROM orders

WHERE order_status = 'Delivered'
  AND quantity > 0
  AND quantity < 10
  AND net_sales IS NOT NULL
  AND net_sales > 0

GROUP BY category

ORDER BY total_sales DESC;



-- =====================================================
-- 5. SALES CHANNEL PERFORMANCE ANALYSIS
-- =====================================================

SELECT
    sales_channel,

    COUNT(DISTINCT order_id) AS total_orders,

    COUNT(DISTINCT customer_id) AS unique_customers,

    SUM(quantity) AS units_sold,

    ROUND(SUM(net_sales), 2) AS total_sales,

    ROUND(
        SUM(net_sales) - SUM(quantity * unit_cost),
        2
    ) AS total_profit,

    ROUND(
        (
            SUM(net_sales) - SUM(quantity * unit_cost)
        ) / SUM(net_sales) * 100,
        2
    ) AS profit_margin,

    ROUND(
        SUM(net_sales) * 100 /
        (SELECT SUM(net_sales)
         FROM orders
         WHERE order_status = 'Delivered'
           AND quantity > 0
           AND quantity < 10
           AND net_sales IS NOT NULL
           AND net_sales > 0),
        2
    ) AS sales_contribution

FROM orders

WHERE order_status = 'Delivered'
  AND quantity > 0
  AND quantity < 10
  AND net_sales IS NOT NULL
  AND net_sales > 0

GROUP BY sales_channel

ORDER BY total_sales DESC;



-- =====================================================
-- 6. REGIONAL PERFORMANCE ANALYSIS
-- =====================================================

SELECT
    COALESCE(NULLIF(TRIM(region), ''), 'Unknown') AS region,

    COUNT(DISTINCT order_id) AS total_orders,

    COUNT(DISTINCT customer_id) AS unique_customers,

    SUM(quantity) AS units_sold,

    ROUND(SUM(net_sales), 2) AS total_sales,

    ROUND(
        SUM(net_sales) - SUM(quantity * unit_cost),
        2
    ) AS total_profit,

    ROUND(
        (
            SUM(net_sales) - SUM(quantity * unit_cost)
        ) / SUM(net_sales) * 100,
        2
    ) AS profit_margin,

    ROUND(
        SUM(net_sales) * 100 /
        (SELECT SUM(net_sales)
         FROM orders
         WHERE order_status = 'Delivered'
           AND quantity > 0
           AND quantity < 10
           AND net_sales IS NOT NULL
           AND net_sales > 0),
        2
    ) AS sales_contribution

FROM orders

WHERE order_status = 'Delivered'
  AND quantity > 0
  AND quantity < 10
  AND net_sales IS NOT NULL
  AND net_sales > 0

GROUP BY COALESCE(NULLIF(TRIM(region), ''), 'Unknown')

ORDER BY total_sales DESC;



-- =====================================================
-- 7. PAYMENT METHOD PERFORMANCE ANALYSIS
-- =====================================================

SELECT
    payment_method,

    COUNT(DISTINCT order_id) AS total_orders,

    COUNT(DISTINCT customer_id) AS unique_customers,

    SUM(quantity) AS units_sold,

    ROUND(SUM(net_sales), 2) AS total_sales,

    ROUND(
        SUM(net_sales) - SUM(quantity * unit_cost),
        2
    ) AS total_profit,

    ROUND(
        (
            SUM(net_sales) - SUM(quantity * unit_cost)
        ) / SUM(net_sales) * 100,
        2
    ) AS profit_margin,

    ROUND(
        SUM(net_sales) * 100 /
        (SELECT SUM(net_sales)
         FROM orders
         WHERE order_status = 'Delivered'
           AND quantity > 0
           AND quantity < 10
           AND net_sales IS NOT NULL
           AND net_sales > 0),
        2
    ) AS sales_contribution

FROM orders

WHERE order_status = 'Delivered'
  AND quantity > 0
  AND quantity < 10
  AND net_sales IS NOT NULL
  AND net_sales > 0

GROUP BY payment_method

ORDER BY total_sales DESC;



-- =====================================================
-- 8. CUSTOMER PURCHASING BEHAVIOUR ANALYSIS
-- =====================================================

SELECT
    customer_id,

    COUNT(DISTINCT order_id) AS total_orders,

    SUM(quantity) AS total_units_purchased,

    ROUND(SUM(net_sales), 2) AS total_spent,

    ROUND(
        SUM(net_sales) - SUM(quantity * unit_cost),
        2
    ) AS total_profit,

    CASE
        WHEN COUNT(DISTINCT order_id) = 1
            THEN 'One-time Customer'
        ELSE 'Repeat Customer'
    END AS customer_type

FROM orders

WHERE order_status = 'Delivered'
  AND quantity > 0
  AND quantity < 10
  AND net_sales IS NOT NULL
  AND net_sales > 0
  AND customer_id IS NOT NULL
  AND TRIM(customer_id) <> ''

GROUP BY customer_id

ORDER BY total_spent DESC;



-- CUSTOMER SUMMARY

SELECT
    COUNT(*) AS total_customers,

    SUM(CASE
        WHEN total_orders = 1 THEN 1
        ELSE 0
    END) AS one_time_customers,

    SUM(CASE
        WHEN total_orders > 1 THEN 1
        ELSE 0
    END) AS repeat_customers,

    ROUND(AVG(total_orders), 2) AS avg_orders_per_customer,

    ROUND(AVG(total_spent), 2) AS avg_spend_per_customer,

    ROUND(
        SUM(CASE WHEN total_orders > 1 THEN 1 ELSE 0 END)
        * 100.0 / COUNT(*),
        2
    ) AS repeat_customer_percentage

FROM (
    SELECT
        customer_id,
        COUNT(DISTINCT order_id) AS total_orders,
        SUM(net_sales) AS total_spent

    FROM orders

    WHERE order_status = 'Delivered'
      AND quantity > 0
      AND quantity < 10
      AND net_sales IS NOT NULL
      AND net_sales > 0
      AND customer_id IS NOT NULL
      AND TRIM(customer_id) <> ''

    GROUP BY customer_id
) AS customer_summary;



-- =====================================================
-- 9. ORDER STATUS ANALYSIS
-- =====================================================

SELECT
    order_status,

    COUNT(DISTINCT order_id) AS total_orders,

    ROUND(
        COUNT(DISTINCT order_id) * 100.0 /
        (SELECT COUNT(DISTINCT order_id) FROM orders),
        2
    ) AS order_percentage

FROM orders

GROUP BY order_status

ORDER BY total_orders DESC;



-- =====================================================
-- 10. PRODUCT RETURN ANALYSIS
-- =====================================================

SELECT
    product_name,

    COUNT(DISTINCT order_id) AS completed_orders,

    COUNT(DISTINCT CASE
        WHEN order_status = 'Returned'
        THEN order_id
    END) AS returned_orders,

    SUM(CASE
        WHEN order_status = 'Returned'
        THEN quantity
        ELSE 0
    END) AS returned_units,

    ROUND(
        COUNT(DISTINCT CASE
            WHEN order_status = 'Returned'
            THEN order_id
        END) * 100.0 /
        COUNT(DISTINCT order_id),
        2
    ) AS return_rate

FROM orders

WHERE order_status IN ('Delivered', 'Returned')

GROUP BY product_name

ORDER BY return_rate DESC;



-- =====================================================
-- 11. CATEGORY RETURN ANALYSIS
-- =====================================================

SELECT
    category,

    COUNT(DISTINCT order_id) AS completed_orders,

    COUNT(DISTINCT CASE
        WHEN order_status = 'Returned'
        THEN order_id
    END) AS returned_orders,

    ROUND(
        COUNT(DISTINCT CASE
            WHEN order_status = 'Returned'
            THEN order_id
        END) * 100.0 /
        COUNT(DISTINCT order_id),
        2
    ) AS return_rate

FROM orders

WHERE order_status IN ('Delivered', 'Returned')

GROUP BY category

ORDER BY return_rate DESC;



-- =====================================================
-- 12. MONTHLY ORDER TRENDS
-- =====================================================

SELECT
    MONTH(order_date) AS month_number,

    MONTHNAME(order_date) AS month,

    COUNT(DISTINCT order_id) AS total_orders,

    COUNT(DISTINCT CASE
        WHEN order_status = 'Delivered'
        THEN order_id
    END) AS delivered_orders,

    COUNT(DISTINCT CASE
        WHEN order_status = 'Returned'
        THEN order_id
    END) AS returned_orders,

    COUNT(DISTINCT CASE
        WHEN order_status = 'Cancelled'
        THEN order_id
    END) AS cancelled_orders,

    COUNT(DISTINCT CASE
        WHEN order_status = 'In Transit'
        THEN order_id
    END) AS in_transit_orders

FROM orders

GROUP BY
    MONTH(order_date),
    MONTHNAME(order_date)

ORDER BY month_number;



-- =====================================================
-- 13. MONTHLY RETURN AND CANCELLATION RATES
-- =====================================================

SELECT
    MONTH(order_date) AS month_number,

    MONTHNAME(order_date) AS month,

    COUNT(DISTINCT order_id) AS total_orders,

    COUNT(DISTINCT CASE
        WHEN order_status = 'Returned'
        THEN order_id
    END) AS returned_orders,

    ROUND(
        COUNT(DISTINCT CASE
            WHEN order_status = 'Returned'
            THEN order_id
        END) * 100.0 /
        COUNT(DISTINCT order_id),
        2
    ) AS return_rate,

    COUNT(DISTINCT CASE
        WHEN order_status = 'Cancelled'
        THEN order_id
    END) AS cancelled_orders,

    ROUND(
        COUNT(DISTINCT CASE
            WHEN order_status = 'Cancelled'
            THEN order_id
        END) * 100.0 /
        COUNT(DISTINCT order_id),
        2
    ) AS cancellation_rate

FROM orders

GROUP BY
    MONTH(order_date),
    MONTHNAME(order_date)

ORDER BY month_number;
