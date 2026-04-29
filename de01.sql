CREATE DATABASE SalesManagement;
USE SalesManagement;

CREATE TABLE products(
	pro_id VARCHAR(10) PRIMARY KEY,
    pro_name VARCHAR(100) NOT NULL,
    pro_brand VARCHAR(100),
    pro_price DECIMAL(15,2) NOT NULL CHECK (pro_price >= 0),
    pro_stock INT DEFAULT 0 CHECK (pro_stock >= 0)
);

CREATE TABLE customers(
	cus_id VARCHAR(10) PRIMARY KEY,
    cus_name VARCHAR(100) NOT NULL,
    cus_email VARCHAR(150) NOT NULL UNIQUE,
    cus_phone VARCHAR(20) UNIQUE, -- 0987678767
    cus_address TEXT NULL
);

CREATE TABLE orders(
	or_id VARCHAR(10) PRIMARY KEY,
    or_date DATETIME DEFAULT current_timestamp,
    or_total DECIMAL(10, 2) CHECK (or_total > 0),
    cus_id VARCHAR(10),
    FOREIGN KEY (cus_id) REFERENCES customers(cus_id)
);

CREATE TABLE order_details(
	or_detail_id INT AUTO_INCREMENT PRIMARY KEY,
    quantity INT NOT NULL CHECK (quantity >= 0),
    sell_price DECIMAL(15, 2) NOT NULL CHECK (sell_price >= 0),
    pro_id VARCHAR(10),
    or_id VARCHAR(10),
    FOREIGN KEY (pro_id) REFERENCES products(pro_id),
    FOREIGN KEY (or_id) REFERENCES orders(or_id)
);

ALTER TABLE orders
ADD COLUMN note TEXT;

ALTER TABLE products
RENAME COLUMN pro_brand to manufacture;
-- MODIFY -> Chỉnh sửa kiểm dữ liệu, ràng buộc
-- CHANGE -> Chỉnh sửa kiểu dữ diệu mới và tên cột mới
-- RENAME -> Chỉnh sửa tên mới

-- DROP TABLE order_details;
-- DROP TABLE orders;

INSERT INTO products
VALUES ('P001', 'May giat', 'Samsung', 15000000, 3),
('P002', 'May suoi', 'Apple', 90000000, 3),
('P003', 'May lanh', 'Casper', 25000000, 30),
('P004', 'May phat dien', 'Sony', 35000000, 1),
('P005', 'May cua', 'Sharp', 5000000, 6);

INSERT INTO customers
VALUES ('CS001', 'Tran Van A', 'a@gmail.com', '0987654321', 'TPHCM'),
('CS002', 'Tran Van B', 'b@gmail.com', NULL , 'TPHCM'),
('CS003', 'Tran Van C', 'c@gmail.com', '0227654321', 'Da Nang'),
('CS004', 'Tran Van D', 'd@gmail.com', NULL , 'Lao cai'),
('CS005', 'Tran Van E', 'e@gmail.com', '0987623321', 'Nha trang');

INSERT INTO orders
VALUES ('OR001', '2026-07-30 18:04:20', 3000000, 'CS001', NULL),
('OR002', '2026-07-30 18:04:20', 5000000, 'CS003', NULL),
('OR003', NULL, 7000000, 'CS003', NULL),
('OR004', '2026-07-30 18:04:20', 8000000, 'CS005', NULL),
('OR005', NULL, 3000000, 'CS001', NULL);

INSERT INTO order_details
VALUES(NULL, 10, 19000000, 'P002', 'OR003'),
(NULL, 15, 13000000, 'P001', 'OR003'),
(NULL, 17, 12000000, 'P003', 'OR003'),
(NULL, 12, 17000000, 'P005', 'OR001'),
(NULL, 11, 11000000, 'P002', 'OR005');

SET SQL_SAFE_UPDATES = 0;
UPDATE products
SET pro_price = pro_price + (pro_price * 0.1)
WHERE manufacture = 'Apple';
-- (pro_price * 1) + (pro_price * 0.1)
--  pro_price *(1 + 0.1) -> pro_price * 1.1

DELETE FROM customers
WHERE cus_phone IS NULL;

SELECT *
FROM products
WHERE pro_price between 10000000 and 20000000;

SELECT *
FROM orders
WHERE or_id = 'OR001';

SELECT or_id as 'Ma don hang', or_date as 'Ngay dat hang'
FROM orders as o, customers as c
WHERE o.cus_id =  c.cus_id AND c.cus_address = 'TPHCM';




