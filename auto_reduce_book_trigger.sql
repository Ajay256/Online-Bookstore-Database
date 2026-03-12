DELIMITER $$

CREATE TRIGGER reduce_book_stock
AFTER INSERT ON order_item
FOR EACH ROW
BEGIN
    UPDATE book
    SET stock = stock - NEW.quantity
    WHERE book_id = NEW.book_id;
END$$

DELIMITER ;