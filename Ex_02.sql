USE exercise;
CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(255) NOT NULL,
    email VARCHAR(255) NOT NULL UNIQUE,
    city VARCHAR(255),
    status ENUM('active', 'inactive') NOT NULL
);
INSERT INTO customers (full_name, email, city, status) VALUES
('Nguyễn Văn An', 'an@gmail.com', 'TP.HCM', 'active'),
('Trần Thị Bình', 'binh@gmail.com', 'Hà Nội', 'active'),
('Lê Văn Cường', 'cuong@gmail.com', 'Đà Nẵng', 'inactive'),
('Phạm Thị Dung', 'dung@gmail.com', 'Hà Nội', 'inactive'),
('Hoàng Văn Em', 'em@gmail.com', 'TP.HCM', 'active');
SELECT *
FROM customers;
SELECT *
FROM customers
WHERE city = 'TP.HCM';
SELECT *
FROM customers
WHERE status = 'active'
AND city = 'Hà Nội';
SELECT *
FROM customers
ORDER BY full_name ASC;
