-- ============================================================
-- Проект: анализ продаж и складских остатков / Project: Sales and Stock Analysis
-- Инструмент / Tool: SQLite / DBeaver
-- Цель: собрать аналитическую таблицу / Goal: build analytical view - sales_raw_sql
-- из таблиц / from tables: products, customers, orders, order_items, stock
-- ============================================================


-- ============================================================
-- 1. Создание таблиц / Create tables
-- ============================================================

CREATE TABLE IF NOT EXISTS products (
    id INTEGER PRIMARY KEY,
    name TEXT,
    category TEXT,
    price INTEGER
);

CREATE TABLE IF NOT EXISTS customers (
    id INTEGER PRIMARY KEY,
    name TEXT,
    city TEXT
);

CREATE TABLE IF NOT EXISTS orders (
    id INTEGER PRIMARY KEY,
    customer_id INTEGER,
    order_date TEXT,
    status TEXT
);

CREATE TABLE IF NOT EXISTS order_items (
    id INTEGER PRIMARY KEY,
    order_id INTEGER,
    product_id INTEGER,
    quantity INTEGER
);

CREATE TABLE IF NOT EXISTS stock (
    product_id INTEGER,
    quantity_in_stock INTEGER
);


-- ============================================================
-- 2. Проверка количества строк после импорта CSV / Row count check after CSV import
-- ============================================================

SELECT 'products' AS table_name, COUNT(*) AS rows_count FROM products
UNION ALL
SELECT 'customers', COUNT(*) FROM customers
UNION ALL
SELECT 'orders', COUNT(*) FROM orders
UNION ALL
SELECT 'order_items', COUNT(*) FROM order_items
UNION ALL
SELECT 'stock', COUNT(*) FROM stock;



-- ============================================================
-- 3. Создание аналитического представления / Create analytical view sales_raw_sql
-- Это аналог плоской таблицы для Excel / Power BI
-- ============================================================

DROP VIEW IF EXISTS sales_raw_sql;

CREATE VIEW sales_raw_sql AS
SELECT
    orders.id AS order_id,
    orders.order_date,

    -- Преобразуем дату из формата ДД.ММ.ГГГГ в месяц формата ГГГГ-ММ
    strftime(
        '%Y-%m',
        substr(orders.order_date, 7, 4) || '-' ||
        substr(orders.order_date, 4, 2) || '-' ||
        substr(orders.order_date, 1, 2)
    ) AS month,

    orders.status,
    customers.name AS customer_name,
    products.name AS product_name,
    products.category,
    order_items.quantity,
    products.price,
    order_items.quantity * products.price AS revenue,
    stock.quantity_in_stock
FROM orders
JOIN customers
    ON customers.id = orders.customer_id
JOIN order_items
    ON order_items.order_id = orders.id
JOIN products
    ON products.id = order_items.product_id
JOIN stock
    ON stock.product_id = products.id;


-- ============================================================
-- 4. Просмотр собранной аналитической таблицы / Preview analytical view
-- ============================================================

SELECT *
FROM sales_raw_sql;


-- ============================================================
-- 5. Проверка расчёта выручки / Revenue check
-- Должны получиться нормальные значения / Expected values:
-- Hoodie: 2 * 3500 = 7000
-- T-shirt: 1 * 1500 = 1500
-- Jeans: 1 * 4200 = 4200
-- ============================================================

SELECT
    order_id,
    product_name,
    quantity,
    price,
    revenue,
    status
FROM sales_raw_sql;


-- ============================================================
-- 6. Выручка по категориям / Revenue by category
-- Отменённые заказы исключаем из расчёта / Cancelled orders excluded
-- ============================================================

SELECT
    category,
    SUM(revenue) AS total_revenue
FROM sales_raw_sql
WHERE status = 'completed'
GROUP BY category
ORDER BY total_revenue DESC;


-- ============================================================
-- 7. Выручка по месяцам / Revenue by month
-- Отменённые заказы исключаем из расчёта / Cancelled orders excluded
-- ============================================================

SELECT
    month,
    SUM(revenue) AS total_revenue
FROM sales_raw_sql
WHERE status = 'completed'
GROUP BY month
ORDER BY month;


-- ============================================================
-- 8. Топ товаров по выручке / Top products by revenue
-- ============================================================

SELECT
    product_name,
    SUM(revenue) AS total_revenue
FROM sales_raw_sql
WHERE status = 'completed'
GROUP BY product_name
ORDER BY total_revenue DESC;


-- ============================================================
-- 9. Остатки по товарам / Stock levels by product
-- MAX используется потому, что товар может повторяться в строках продаж 
-- MAX() used because a product may appear in multiple order rows
-- ============================================================

SELECT
    product_name,
    MAX(quantity_in_stock) AS quantity_in_stock
FROM sales_raw_sql
GROUP BY product_name
ORDER BY quantity_in_stock ASC;


-- ============================================================
-- 10. KPI-показатели для дашборда / KPI summary
-- ============================================================

-- Общая выручка по завершённым заказам / Total revenue (completed orders)
SELECT
    SUM(revenue) AS total_revenue
FROM sales_raw_sql
WHERE status = 'completed';


-- Количество завершённых заказов / Completed orders count
SELECT
    COUNT(*) AS completed_orders_count
FROM orders
WHERE status = 'completed';


-- Средний чек по завершённым заказам / Average ordrer value (completed orders)
WITH order_revenue AS (
    SELECT
        order_id,
        SUM(revenue) AS order_total
    FROM sales_raw_sql
    WHERE status = 'completed'
    GROUP BY order_id
)
SELECT
    AVG(order_total) AS average_order_value
FROM order_revenue;


-- ============================================================
-- 11. Контрольная проверка итогов / Final check
-- Ожидаемые значения / Expected values:
--  Общая выручка = 30 700; total_revenue = 30700
-- Завершённых заказов / completed orders = 4
-- Средний чек / average_order_value =  7 675
-- ============================================================

SELECT
    SUM(revenue) AS total_revenue,
    COUNT(DISTINCT order_id) AS completed_orders_count,
    SUM(revenue) / COUNT(DISTINCT order_id) AS average_order_value
FROM sales_raw_sql
WHERE status = 'completed';