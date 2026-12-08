USE EcommerceDB;
GO

/* =========================================================
   1) vw_sales  |  Grain: سطر منتج  |  المتوقع: 75,156
   ========================================================= */
 ALTER VIEW dbo.vw_sales AS
WITH item_dedup AS (
    SELECT *,
           ROW_NUMBER() OVER (PARTITION BY order_item_id ORDER BY order_item_id) AS rn
    FROM dbo.order_items_raw
),
order_dedup AS (
    SELECT *,
           ROW_NUMBER() OVER (PARTITION BY order_id ORDER BY order_id) AS rn
    FROM dbo.orders_raw
)
SELECT i.order_item_id,
       i.order_id,
       i.product_id,
       i.quantity,
       i.unit_price_egp,
       o.coupon_code,
       o.customer_id,
       o.delay_days,
       o.delivery_date,
       o.discount_pct,
       o.order_date,
       o.order_status,
       o.payment_method,
       o.promised_days,
       o.sales_channel,
       o.shipping_city,
       o.shipping_fee_egp,
       p.product_name,
       p.category,
       p.brand,
       p.unit_cost_egp,
       p.list_price_egp,
       c.acquisition_channel,
       c.age,
       c.city,
       c.gender,
       c.signup_date,
       c.customer_name
FROM item_dedup i
JOIN order_dedup o
    ON i.order_id = o.order_id
JOIN dbo.products_raw p
    ON i.product_id = p.product_id
JOIN dbo.customers_raw c
    ON o.customer_id = c.customer_id
WHERE i.rn = 1
  AND o.rn = 1;
GO

/* =========================================================
   2) vw_support  |  Grain: تذكرة  |  المتوقع: 7,906
   ========================================================= */
 ALTER VIEW dbo.vw_support AS
WITH ticket_dedup AS (
    SELECT *,
           ROW_NUMBER() OVER (PARTITION BY ticket_id ORDER BY ticket_id) AS rn
    FROM dbo.support_tickets_raw
),
order_dedup AS (
    SELECT *,
           ROW_NUMBER() OVER (PARTITION BY order_id ORDER BY order_id) AS rn
    FROM dbo.orders_raw
)
SELECT t.ticket_id,
       t.order_id,
       t.customer_id,
       t.created_at,
       t.issue_type,
       t.priority,
       t.contact_channel,
       t.agent_id,
       t.ticket_status,
       t.resolved_at,
       t.resolution_hours,
       t.csat_score
FROM ticket_dedup t
JOIN order_dedup o
    ON t.order_id = o.order_id
WHERE t.rn = 1
  AND o.rn = 1;
GO

/* =========================================================
   3) فحوصات
   ========================================================= */
SELECT COUNT(*) AS sales_rows   FROM dbo.vw_sales;     -- 75156
SELECT COUNT(*) AS support_rows FROM dbo.vw_support;   -- 7906
GO
