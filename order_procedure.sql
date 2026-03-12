DELIMITER $$

CREATE PROCEDURE place_order (
    IN p_customer_id INT,
    IN p_book_id INT,
    IN p_quantity INT
)
BEGIN
    DECLARE v_price DECIMAL(10,2);
    DECLARE v_order_id INT;

    -- Get book price
    SELECT price INTO v_price
    FROM book
    WHERE book_id = p_book_id;

    -- Create order
    INSERT INTO orders (customer_id, status)
    VALUES (p_customer_id, 'Confirmed');

    SET v_order_id = LAST_INSERT_ID();
    

    -- Insert order item
    INSERT INTO order_item (order_id, book_id, quantity, price)
    VALUES (v_order_id, p_book_id, p_quantity, v_price);

    -- Update total amount
    UPDATE orders
    SET total_amount = p_quantity * v_price
    WHERE order_id = v_order_id;
END$$

DELIMITER ;

-- Call Procedure

CALL place_order(1, 2, 2);