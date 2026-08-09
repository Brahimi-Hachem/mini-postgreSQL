-- ============================================================
-- CHALLENGE 01 — List Customers
-- ============================================================

SELECT *
FROM customers
ORDER BY last_name ASC;


-- ============================================================
-- CHALLENGE 02 — Products Above €100
-- ============================================================

SELECT *
FROM products
WHERE price > 100
ORDER BY price DESC;


-- ============================================================
-- CHALLENGE 03 — Products With More Than 20 Items in Stock
-- ============================================================

SELECT *
FROM products
WHERE stock_quantity > 20;


-- ============================================================
-- CHALLENGE 04 — Orders With Customer Information
-- ============================================================

SELECT
    o.order_id,
    c.first_name,
    c.last_name,
    o.order_date,
    o.status
FROM orders o
LEFT JOIN customers c
    ON o.customer_id = c.customer_id;


-- ============================================================
-- CHALLENGE 05 — Order Items With Product Information
-- ============================================================

SELECT
    oi.order_id,
    p.name AS product_name,
    oi.quantity,
    oi.unit_price
FROM order_items oi
LEFT JOIN products p
    ON oi.product_id = p.product_id;


-- ============================================================
-- CHALLENGE 06 — Complete Order Details
-- ============================================================

SELECT
    oi.order_id,
    c.first_name,
    c.last_name,
    p.name AS product_name,
    oi.quantity,
    oi.unit_price
FROM order_items oi
LEFT JOIN orders o
    ON oi.order_id = o.order_id
LEFT JOIN customers c
    ON o.customer_id = c.customer_id
LEFT JOIN products p
    ON oi.product_id = p.product_id;


-- ============================================================
-- CHALLENGE 07 — Calculate Order Item Totals
-- ============================================================

SELECT
    oi.order_id,
    p.name AS product_name,
    oi.quantity,
    oi.unit_price,
    (oi.quantity * oi.unit_price) AS total_price
FROM order_items oi
LEFT JOIN products p
    ON oi.product_id = p.product_id;


-- ============================================================
-- CHALLENGE 08 — Total Value of Each Order
-- ============================================================

SELECT
    oi.order_id,
    SUM(oi.quantity * oi.unit_price) AS total_price
FROM order_items oi
GROUP BY oi.order_id
ORDER BY oi.order_id;


-- ============================================================
-- CHALLENGE 09 — Total Spending Per Customer
-- Includes customers who have spent €0
-- ============================================================

SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    COALESCE(
        SUM(oi.quantity * oi.unit_price),
        0
    ) AS total_spent
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
LEFT JOIN order_items oi
    ON o.order_id = oi.order_id
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name
ORDER BY total_spent DESC;


-- ============================================================
-- CHALLENGE 10 — Average Order Value
-- ============================================================

SELECT
    AVG(order_total) AS average_order_value
FROM (
    SELECT
        order_id,
        SUM(quantity * unit_price) AS order_total
    FROM order_items
    GROUP BY order_id
) AS order_totals;


-- ============================================================
-- CHALLENGE 11 — Customers Who Spent More Than €300
-- ============================================================

SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    SUM(oi.quantity * oi.unit_price) AS total_spent
FROM order_items oi
LEFT JOIN orders o
    ON oi.order_id = o.order_id
LEFT JOIN customers c
    ON o.customer_id = c.customer_id
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name
HAVING SUM(oi.quantity * oi.unit_price) > 300
ORDER BY total_spent DESC;


-- ============================================================
-- CHALLENGE 12 — Best-Selling Products
-- ============================================================

SELECT
    p.product_id,
    p.name AS product_name,
    COALESCE(SUM(oi.quantity), 0) AS total_quantity_sold
FROM products p
LEFT JOIN order_items oi
    ON p.product_id = oi.product_id
GROUP BY
    p.product_id,
    p.name
ORDER BY total_quantity_sold DESC;


-- ============================================================
-- CHALLENGE 13 — Revenue Generated Per Product
-- ============================================================

SELECT
    p.product_id,
    p.name AS product_name,
    COALESCE(
        SUM(oi.quantity * oi.unit_price),
        0
    ) AS total_revenue
FROM products p
LEFT JOIN order_items oi
    ON p.product_id = oi.product_id
GROUP BY
    p.product_id,
    p.name
ORDER BY total_revenue DESC;


-- ============================================================
-- CHALLENGE 14 — Customers With No Orders
-- ============================================================

SELECT
    c.customer_id,
    c.first_name,
    c.last_name,
    COUNT(o.order_id) AS total_orders
FROM customers c
LEFT JOIN orders o
    ON c.customer_id = o.customer_id
GROUP BY
    c.customer_id,
    c.first_name,
    c.last_name
HAVING COUNT(o.order_id) = 0;


-- ============================================================
-- CHALLENGE 15 — Products Never Ordered
-- ============================================================

SELECT
    p.product_id,
    p.name AS product_name,
    COALESCE(SUM(oi.quantity), 0) AS total_quantity_sold
FROM products p
LEFT JOIN order_items oi
    ON p.product_id = oi.product_id
GROUP BY
    p.product_id,
    p.name
HAVING COALESCE(SUM(oi.quantity), 0) = 0;


-- ============================================================
-- CHALLENGE 16 — Orders above average
-- ============================================================

Select
    order_id,
    COALESCE(SUM(quantity * unit_price), 0) AS order_total
FROM order_items
group by order_id
HAVING coalesce(sum(quantity * unit_price), 0) >
    (SELECT
        AVG(order_total) AS average_order_value
    FROM (
        SELECT
            order_id,
            SUM(quantity * unit_price) AS order_total
        FROM order_items
        GROUP BY order_id
    ) AS order_totals)


-- ============================================================
-- CHALLENGE 17 — Most expensive product ordered
-- ============================================================

SELECT 
    p.product_id,
    p.name AS product_name,
    oi.unit_price AS max_unit_price
FROM products p
INNER JOIN 
    (SELECT 
        product_id,
        MAX(unit_price) AS unit_price
    FROM order_items
    GROUP BY product_id
    order by unit_price DESC
    LIMIT 1) AS oi
    ON p.product_id = oi.product_id
    
-- ============================================================
-- CHALLENGE 18 — Customers above average spending
-- ============================================================


SELECT
    a.customer_id,
    a.first_name,
    a.last_name,
    COALESCE(SUM(b.quantity * b.unit_price), 0) AS total_spent
FROM customers a
LEFT JOIN orders c
    ON a.customer_id = c.customer_id
LEFT JOIN order_items b
    ON c.order_id = b.order_id
GROUP BY
    a.customer_id,
    a.first_name,
    a.last_name
HAVING COALESCE(SUM(b.quantity * b.unit_price), 0) >
(
    SELECT AVG(total_spent)
    FROM (
        SELECT
            o.customer_id,
            SUM(oi.quantity * oi.unit_price) AS total_spent
        FROM orders o
        JOIN order_items oi
            ON o.order_id = oi.order_id
        GROUP BY o.customer_id
    ) AS total_spending
);



-- ============================================================
-- CHALLENGE 19 — Orders in July
-- ============================================================


Select
    o.order_id,
    c.first_name,
    c.last_name,
    o.order_date,
    SUM(oi.quantity * oi.unit_price) AS order_total
from orders o
    LEFT JOIN customers c
    ON o.customer_id = c.customer_id
    LEFT JOIN order_items oi
    ON o.order_id = oi.order_id
    WHERE o.order_date BETWEEN '2026-07-01' AND '2026-07-31'
    GROUP BY o.order_id, c.first_name, c.last_name, o.order_date;




-- ============================================================
-- CHALLENGE 20 — Monthly revenue
-- ============================================================


Select 
    CONCAT(EXTRACT(MONTH FROM o.order_date), '-',  EXTRACT(YEAR FROM o.order_date)) AS order_month,
    SUM(oi.quantity * oi.unit_price) AS monthly_revenue
    from orders o
    LEFT JOIN order_items oi
    ON o.order_id = oi.order_id
    GROUP BY order_month
    ORDER BY order_month;


-- ============================================================
-- CHALLENGE 21 - 25 — insertion 
-- ============================================================

insert into products (name, description, price, stock_quantity) 
values ('Invalid Product', 'This product has an invalid price.', -10, 5);


insert into products (name, description, price, stock_quantity) 
values ('Invalid Product', 'This product has an invalid price.', 20,-10);


insert into customers (customer_id, first_name, last_name, email, phone) 
values (9999, 'Invalid', 'Customer', 'invalid.customer@example.com', '123-456-7890');



insert into orders (order_id, customer_id, order_date, status)
values (1, 1, '2026-07-15', 'banana');


insert into order_items (order_item_id, order_id, product_id, quantity, unit_price)
values (1, 1, 1, 5, 10);





-- ============================================================
-- FINAL BOSS
-- ============================================================

-- CUSTOMER REPORT
SELECT 
    C.customer_id,
    CONCAT(C.first_name, ' ', C.last_name) AS customer_name,
    COALESCE(COUNT(DISTINCT O.order_id), 0) AS total_orders,
    COALESCE(COUNT(DISTINCT oi.product_id), 0) AS total_products_ordered,
    COALESCE(SUM(oi.quantity * oi.unit_price), 0) AS total_spent,
    COALESCE(AVG(oi.quantity * oi.unit_price), 0) AS average_order_value
FROM customers C
LEFT JOIN orders O ON C.customer_id = O.customer_id
LEFT JOIN order_items oi ON O.order_id = oi.order_id
GROUP BY C.customer_id, C.first_name, C.last_name
ORDER BY total_spent DESC;


-- INVENTORY REPORT
SELECT 
    P.product_id,
    P.name AS product_name,
    P.stock_quantity,
    COALESCE(SUM(oi.quantity), 0) AS total_quantity_sold,
    COALESCE(SUM(oi.quantity * oi.unit_price), 0) AS total_revenue
FROM products P
LEFT JOIN order_items oi ON P.product_id = oi.product_id
GROUP BY P.product_id, P.name, P.stock_quantity
ORDER BY total_quantity_sold DESC;