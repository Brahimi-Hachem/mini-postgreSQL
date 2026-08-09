INSERT INTO customers (
    first_name,
    last_name,
    email,
    phone
)
VALUES
    ('Adam', 'Bennett', 'adam.bennett@example.com', '+213551234567'),
    ('Sofia', 'Martin', 'sofia.martin@example.com', '+213552345678'),
    ('Yanis', 'Haddad', 'yanis.haddad@example.com', '+213553456789'),
    ('Emma', 'Carter', 'emma.carter@example.com', '+213554567890'),
    ('Lucas', 'Moreau', 'lucas.moreau@example.com', '+213555678901');




INSERT INTO products (
    name,
    description,
    price,
    stock_quantity
)
VALUES
    ('Mechanical Keyboard',
     'RGB mechanical keyboard with blue switches',
     79.99,
     25),

    ('Wireless Mouse',
     'Ergonomic wireless mouse with adjustable DPI',
     39.99,
     50),

    ('USB-C Hub',
     '7-in-1 USB-C hub with HDMI and USB 3.0',
     49.99,
     30),

    ('27-inch Monitor',
     '27-inch 1440p IPS monitor',
     299.99,
     15),

    ('Laptop Stand',
     'Adjustable aluminum laptop stand',
     45.00,
     40),

    ('Webcam',
     'Full HD webcam with built-in microphone',
     69.99,
     20),

    ('Noise Cancelling Headphones',
     'Wireless headphones with active noise cancellation',
     149.99,
     18),

    ('External SSD',
     '1TB portable USB-C external SSD',
     109.99,
     22),

    ('Desk Lamp',
     'LED desk lamp with adjustable brightness',
     34.99,
     35),

    ('USB-C Cable',
     '2-meter braided USB-C charging cable',
     14.99,
     100);


INSERT INTO orders (
    customer_id,
    order_date,
    status
)
VALUES
    (1, '2026-07-01 10:15:00', 'completed'),
    (2, '2026-07-03 14:30:00', 'completed'),
    (3, '2026-07-05 09:45:00', 'pending'),
    (1, '2026-07-08 16:20:00', 'completed'),
    (4, '2026-07-10 11:00:00', 'cancelled'),
    (5, '2026-07-12 13:10:00', 'completed'),
    (2, '2026-07-15 17:45:00', 'pending'),
    (3, '2026-07-18 10:30:00', 'completed'),
    (5, '2026-07-22 15:00:00', 'completed'),
    (1, '2026-07-25 12:25:00', 'pending');




INSERT INTO order_items (
    order_id,
    product_id,
    quantity,
    unit_price
)
VALUES
    -- Order 1
    (1, 1, 1, 79.99),
    (1, 2, 2, 39.99),

    -- Order 2
    (2, 4, 1, 299.99),
    (2, 5, 1, 45.00),

    -- Order 3
    (3, 7, 1, 149.99),
    (3, 10, 3, 14.99),

    -- Order 4
    (4, 3, 2, 49.99),
    (4, 6, 1, 69.99),

    -- Order 5
    (5, 8, 1, 109.99),

    -- Order 6
    (6, 1, 1, 79.99),
    (6, 9, 2, 34.99),

    -- Order 7
    (7, 2, 1, 39.99),
    (7, 10, 2, 14.99),

    -- Order 8
    (8, 4, 2, 299.99),
    (8, 7, 1, 149.99),

    -- Order 9
    (9, 5, 1, 45.00),
    (9, 8, 1, 109.99),

    -- Order 10
    (10, 3, 1, 49.99),
    (10, 6, 1, 69.99);