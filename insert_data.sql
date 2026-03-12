
-- insert customers

INSERT INTO customer (name, email, phone)
VALUES
('Ajay Verma', 'ajay@gmail.com', '987654365'),
('Rohit Sharma', 'rohit@gmail.com', '9123456789');

-- Insert Authors

INSERT INTO author (author_name)
VALUES
('Chetan Bhagat'),
('J.K. Rowling');

-- Insert Books

INSERT INTO book (author_id, title, price, stock)
VALUES
(1, 'Half Girlfriend', 299.00, 50),
(2, 'Harry Potter', 499.00, 30);

-- Create orders

INSERT INTO orders (customer_id, status)
VALUES
(1, 'Pending'),
(2, 'Confirmed');

-- Add Order Items

INSERT INTO order_item (order_id, book_id, quantity, price)
VALUES
(1, 1, 2, 299.00),
(1, 2, 1, 499.00),
(2, 2, 3, 499.00);

