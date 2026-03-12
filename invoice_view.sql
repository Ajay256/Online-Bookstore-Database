CREATE VIEW order_invoice AS
SELECT 
    o.order_id,
    c.name AS customer_name,
    b.title AS book_title,
    oi.quantity,
    oi.price,
    (oi.quantity * oi.price) AS item_total,
    o.order_date,
    o.status
FROM orders o
JOIN customer c ON o.customer_id = c.customer_id
JOIN order_item oi ON o.order_id = oi.order_id
JOIN book b ON oi.book_id = b.book_id;