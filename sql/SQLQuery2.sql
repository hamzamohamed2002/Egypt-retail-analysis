USE EcommerceDB;
GO

/* =========================================================
   1) عدد صفوف كل جدول
   المتوقع: customers 6630 | order_items 75907 | orders 42108
            products 110  | support_tickets 7985
   ========================================================= */
SELECT COUNT(*) AS total_rows FROM dbo.customers_raw;
SELECT COUNT(*) AS total_rows FROM dbo.order_items_raw;
SELECT COUNT(*) AS total_rows FROM dbo.orders_raw;
SELECT COUNT(*) AS total_rows FROM dbo.products_raw;
SELECT COUNT(*) AS total_rows FROM dbo.support_tickets_raw;
GO

/* =========================================================
   2) إجمالي الصفوف مقابل القيم المختلفة في orders
   المتوقع: 42108 مقابل 41486 (622 صف مكرر)
   ========================================================= */
SELECT COUNT(*)                 AS total_rows,
       COUNT(DISTINCT order_id) AS distinct_orders
FROM dbo.orders_raw;
GO

/* =========================================================
   3) كشف التكرار في كل جدول
   المتوقع: orders 622 | order_items 751 | support_tickets 79
   ========================================================= */
SELECT order_id, COUNT(*) AS time_repeated
FROM dbo.orders_raw
GROUP BY order_id
HAVING COUNT(*) > 1;

SELECT order_item_id, COUNT(*) AS time_repeated
FROM dbo.order_items_raw
GROUP BY order_item_id
HAVING COUNT(*) > 1;

SELECT ticket_id, COUNT(*) AS time_repeated
FROM dbo.support_tickets_raw
GROUP BY ticket_id
HAVING COUNT(*) > 1;
GO

/* =========================================================
   4) فحص صف مكرر بالعين (المفروض يطلع صفين متطابقين)
   ========================================================= */
SELECT * FROM dbo.orders_raw         WHERE order_id      = '718367';
SELECT * FROM dbo.order_items_raw    WHERE order_item_id = '208';
SELECT * FROM dbo.support_tickets_raw WHERE ticket_id    = '90006';
GO

/* =========================================================
   5) صف واحد لكل سجل بـ ROW_NUMBER
   المتوقع: orders 41486 | order_items 75156 | support_tickets 7906
   ========================================================= */
WITH orders_dedup AS (
    SELECT *,
           ROW_NUMBER() OVER (PARTITION BY order_id ORDER BY order_id) AS rn
    FROM dbo.orders_raw
)
SELECT * FROM orders_dedup WHERE rn = 1;
GO

WITH items_dedup AS (
    SELECT *,
           ROW_NUMBER() OVER (PARTITION BY order_item_id ORDER BY order_item_id) AS rn
    FROM dbo.order_items_raw
)
SELECT * FROM items_dedup WHERE rn = 1;
GO

WITH tickets_dedup AS (
    SELECT *,
           ROW_NUMBER() OVER (PARTITION BY ticket_id ORDER BY ticket_id) AS rn
    FROM dbo.support_tickets_raw
)
SELECT * FROM tickets_dedup WHERE rn = 1;
GO
