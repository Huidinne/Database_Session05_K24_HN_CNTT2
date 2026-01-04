CREATE DATABASE exercise;
USE exercise;
CREATE TABLE Product (
    product_id INT AUTO_INCREMENT PRIMARY KEY,
    product_name VARCHAR(255) NOT NULL,
    price DECIMAL(10,2) NOT NULL CHECK (price >= 0),
    stock INT NOT NULL CHECK (stock >= 0),
    status ENUM('active', 'inactive') NOT NULL
);
INSERT INTO Product (product_name, price, stock, status) VALUES
('Laptop Dell', 15000000, 10, 'active'),
('Chuột Logitech', 500000, 50, 'active'),
('Bàn phím cơ', 1200000, 20, 'active'),
('Tai nghe Bluetooth', 900000, 0, 'inactive'),
('Màn hình Samsung', 3200000, 5, 'active');
SELECT *
FROM Product;
SELECT *
FROM Product
WHERE status = 'active';
SELECT *
FROM Product
WHERE price > 1000000;
SELECT *
FROM Product
WHERE status = 'active'
ORDER BY price ASC;
