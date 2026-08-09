index customers_name_idx on customers(first_name, last_name);
index orders_date_idx on orders(order_date);
index orders_customer_idx on orders(customer_id);
index order_items_order_id_idx on order_items(order_id, product_id);