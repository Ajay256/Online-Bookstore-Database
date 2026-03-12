
-- Customer Table

create table customer (
customer_id int primary key auto_increment,
name varchar(100) not null,
email varchar(120) unique not null,
phone varchar(15)
);

-- Author Table

create table author (
author_id int primary key auto_increment,
author_name varchar(100) not null
);

-- Book table

CREATE TABLE book (
    book_id INT PRIMARY KEY AUTO_INCREMENT,
    author_id INT NOT NULL,
    title VARCHAR(200) NOT NULL,
    price DECIMAL(10,2) NOT NULL CHECK (price > 0),
    stock INT NOT NULL DEFAULT 0 CHECK (stock >= 0),

    FOREIGN KEY (author_id) REFERENCES author(author_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- Orders Table 

CREATE TABLE orders (
    order_id INT PRIMARY KEY AUTO_INCREMENT,
    customer_id INT NOT NULL,
    order_date DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    total_amount DECIMAL(10,2) NOT NULL DEFAULT 0,
    status VARCHAR(20) NOT NULL DEFAULT 'Pending',

    FOREIGN KEY (customer_id) REFERENCES customer(customer_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

-- Order_item Table

CREATE TABLE order_item (
    order_item_id INT PRIMARY KEY AUTO_INCREMENT,
    order_id INT NOT NULL,
    book_id INT NOT NULL,
    quantity INT NOT NULL CHECK (quantity > 0),
    price DECIMAL(10,2) NOT NULL CHECK (price > 0),

    FOREIGN KEY (order_id) REFERENCES orders(order_id)
        ON UPDATE CASCADE
        ON DELETE CASCADE,

    FOREIGN KEY (book_id) REFERENCES book(book_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    UNIQUE(order_id, book_id)
);